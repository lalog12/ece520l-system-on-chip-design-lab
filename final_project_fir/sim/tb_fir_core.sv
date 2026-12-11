`timescale 1ns/1ps
module tb_fir_core;
    reg clk=0;
    always #5 clk=~clk;
    reg resetn=0, in_valid=0, out_ready=0;
    reg signed [15:0] in_data=0;
    wire in_ready, out_valid, busy;
    wire signed [15:0] out_data;
    fir_core dut(.*);
    integer f, log_f, capture_f, total, status, case_id, sample_index, x, expected;
    integer previous_case=-1, count=0, latency, stall, snapshot;

    initial begin
        #3000000; $fatal(1,"Core simulation watchdog");
    end
    initial begin
        if ($signed(dut.quantize(40'sd16383)) !== 16'sd0 ||
            $signed(dut.quantize(40'sd16384)) !== 16'sd1 ||
            $signed(dut.quantize(-40'sd16383)) !== 16'sd0 ||
            $signed(dut.quantize(-40'sd16384)) !== -16'sd1 ||
            $signed(dut.quantize(40'sd1073741824)) !== 16'sh7fff ||
            $signed(dut.quantize(-40'sd1073741824)) !== 16'sh8000)
            $fatal(1,"Quantizer boundary check failed");
        f=$fopen("data/test_vectors.txt","r");
        log_f=$fopen("results/core_samples.csv","w");
        capture_f=$fopen("results/rtl_capture.csv","w");
        if (!f || !log_f || !capture_f) $fatal(1,"Cannot open vector/output files");
        $fdisplay(log_f,"case_id,sample_index,input,output_rtl,output_reference");
        $fdisplay(capture_f,"# source=rtl_simulation");
        $fdisplay(capture_f,"# sample_rate_hz=48000");
        $fdisplay(capture_f,"# sample_count=1536");
        $fdisplay(capture_f,"sample_index,input,output_rtl,output_reference");
        status=$fscanf(f,"%d\n",total);
        if(status!=1) $fatal(1,"Invalid vector count");
        repeat(3) @(negedge clk);
        resetn=1;
        while(count<total) begin
            status=$fscanf(f,"%d %d %d %d\n",case_id,sample_index,x,expected);
            if(status!=4) $fatal(1,"Malformed vector %0d",count);
            if(case_id!=previous_case) begin
                @(negedge clk); resetn=0;
                repeat(2) @(negedge clk);
                resetn=1; previous_case=case_id;
            end
            while(!in_ready) @(negedge clk);
            in_data=x; in_valid=1;
            @(negedge clk); in_valid=0;
            latency=0;
            while(!out_valid) begin
                @(negedge clk); latency=latency+1;
                if(latency>17) $fatal(1,"Core did not finish");
            end
            if(latency!=16 || busy || in_ready)
                $fatal(1,"Core handshake/latency failure: %0d",latency);
            if($signed(out_data)!==expected)
                $fatal(1,"Mismatch case=%0d n=%0d input=%0d expected=%0d got=%0d",
                       case_id,sample_index,x,expected,$signed(out_data));
            snapshot=$signed(out_data);
            // A producer may assert valid under output backpressure; it must not be accepted.
            in_valid=1; in_data=16'sd123;
            for(stall=0; stall<(count%4)+1; stall=stall+1) begin
                @(negedge clk);
                if(!out_valid || in_ready || $signed(out_data)!==snapshot)
                    $fatal(1,"Output changed under backpressure");
            end
            in_valid=0;
            $fdisplay(log_f,"%0d,%0d,%0d,%0d,%0d",case_id,sample_index,x,snapshot,expected);
            if(case_id==8)
                $fdisplay(capture_f,"%0d,%0d,%0d,%0d",sample_index,x,snapshot,expected);
            out_ready=1; @(negedge clk); out_ready=0;
            count=count+1;
        end
        // Reset while a MAC is in flight and ensure all state is cleared.
        in_valid=1; in_data=32767; @(negedge clk); in_valid=0;
        repeat(4) @(negedge clk);
        resetn=0; repeat(2) @(negedge clk); resetn=1;
        in_valid=1; in_data=0; @(negedge clk); in_valid=0;
        while(!out_valid) @(negedge clk);
        if(out_data!==16'sd0) $fatal(1,"Reset did not clear history");
        $fdisplay(capture_f,"# end_capture=1");
        $fclose(f); $fclose(log_f); $fclose(capture_f);
        $display("PASS: FIR core %0d vectors, 16-cycle MAC latency, output stalls and mid-MAC reset",count);
        $finish;
    end
endmodule
