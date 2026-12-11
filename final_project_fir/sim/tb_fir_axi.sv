`timescale 1ns/1ps
module tb_fir_axi;
    reg s_axi_aclk=0;
    always #5 s_axi_aclk=~s_axi_aclk;
    reg s_axi_aresetn=0;
    reg [31:0] s_axi_awaddr=0, s_axi_wdata=0, s_axi_araddr=0;
    reg [2:0] s_axi_awprot=0, s_axi_arprot=0;
    reg [3:0] s_axi_wstrb=0;
    reg s_axi_awvalid=0, s_axi_wvalid=0, s_axi_bready=0;
    reg s_axi_arvalid=0, s_axi_rready=0;
    wire s_axi_awready, s_axi_wready, s_axi_arready;
    wire [1:0] s_axi_bresp, s_axi_rresp;
    wire s_axi_bvalid, s_axi_rvalid;
    wire [31:0] s_axi_rdata;
    fir_axi dut(.*);
    integer f, log_f, total, parsed, case_id, index, x, expected, count=0;
    integer previous_case=-1, case_length=0, checks=0;
    reg [31:0] value;
    reg [1:0] response;

    task automatic send_aw(input [31:0] address, input integer delay_cycles);
        begin
            repeat(delay_cycles) @(negedge s_axi_aclk);
            @(negedge s_axi_aclk); s_axi_awaddr=32'h43c00000+address; s_axi_awvalid=1;
            @(posedge s_axi_aclk);
            while(!s_axi_awready) @(posedge s_axi_aclk);
            @(negedge s_axi_aclk); s_axi_awvalid=0;
        end
    endtask
    task automatic send_w(input [31:0] data, input [3:0] strobe, input integer delay_cycles);
        begin
            repeat(delay_cycles) @(negedge s_axi_aclk);
            @(negedge s_axi_aclk); s_axi_wdata=data; s_axi_wstrb=strobe; s_axi_wvalid=1;
            @(posedge s_axi_aclk);
            while(!s_axi_wready) @(posedge s_axi_aclk);
            @(negedge s_axi_aclk); s_axi_wvalid=0;
        end
    endtask
    task automatic write_reg(input [31:0] address, input [31:0] data,
                             input [3:0] strobe, input integer aw_delay,
                             input integer w_delay, input [1:0] wanted_response);
        reg [1:0] saved;
        integer k;
        begin
            fork
                send_aw(address, aw_delay);
                send_w(data, strobe, w_delay);
            join
            while(!s_axi_bvalid) @(negedge s_axi_aclk);
            saved=s_axi_bresp;
            for(k=0;k<3;k=k+1) begin
                @(negedge s_axi_aclk);
                if(!s_axi_bvalid || s_axi_bresp!==saved)
                    $fatal(1,"AXI B changed under backpressure");
            end
            if(saved!==wanted_response)
                $fatal(1,"Write addr=%h expected BRESP=%d got=%d",address,wanted_response,saved);
            s_axi_bready=1; @(negedge s_axi_aclk); s_axi_bready=0;
            checks=checks+1;
        end
    endtask
    task automatic read_reg(input [31:0] address, input [1:0] wanted_response,
                            output [31:0] data);
        reg [31:0] saved;
        reg [1:0] saved_response;
        integer k;
        begin
            @(negedge s_axi_aclk); s_axi_araddr=32'h43c00000+address; s_axi_arvalid=1;
            @(posedge s_axi_aclk);
            while(!s_axi_arready) @(posedge s_axi_aclk);
            @(negedge s_axi_aclk); s_axi_arvalid=0;
            while(!s_axi_rvalid) @(negedge s_axi_aclk);
            saved=s_axi_rdata; saved_response=s_axi_rresp;
            for(k=0;k<3;k=k+1) begin
                @(negedge s_axi_aclk);
                if(!s_axi_rvalid || s_axi_rdata!==saved || s_axi_rresp!==saved_response)
                    $fatal(1,"AXI R changed under backpressure");
            end
            if(saved_response!==wanted_response)
                $fatal(1,"Read addr=%h expected RRESP=%d got=%d",address,wanted_response,saved_response);
            data=saved;
            s_axi_rready=1; @(negedge s_axi_aclk); s_axi_rready=0;
            checks=checks+1;
        end
    endtask
    task automatic wait_valid;
        reg [31:0] status_value;
        integer polls;
        begin
            status_value=0; polls=0;
            while(!(status_value & 2)) begin
                read_reg(4,0,status_value); polls=polls+1;
                if(polls>10) $fatal(1,"Timeout waiting for result");
            end
        end
    endtask
    task automatic check_value(input [31:0] actual, input [31:0] wanted);
        begin
            if(actual!==wanted) $fatal(1,"Register expected=%h got=%h",wanted,actual);
        end
    endtask
    initial begin #15000000; $fatal(1,"AXI watchdog"); end
    initial begin
        repeat(4) @(negedge s_axi_aclk); s_axi_aresetn=1;
        read_reg(24,0,value); check_value(value,32'h46495210);
        read_reg(4,0,value); check_value(value,4);
        read_reg(12,2,value); // Empty result is an error, not a stale sample.
        read_reg(8,2,value); // Input is write-only.
        read_reg(32'h1004,2,value); // No register aliasing outside the block.
        read_reg(5,2,value); // Unaligned address.
        write_reg(4,123,15,0,3,2); // Read-only write, AW first.
        write_reg(9,123,15,3,0,2); // Unaligned write, W first.
        write_reg(8,123,1,0,0,2); // Reject incomplete sample writes.
        write_reg(8,123,0,0,0,0); // Null write leaves history/count untouched.
        write_reg(0,2,1,0,0,2); // Undefined control bit.
        read_reg(16,0,value); check_value(value,0);
        // Reset with AW buffered but W absent must discard the partial write.
        send_aw(8,0);
        @(negedge s_axi_aclk); s_axi_aresetn=0;
        repeat(2) @(negedge s_axi_aclk); s_axi_aresetn=1;
        read_reg(16,0,value); check_value(value,0);
        write_reg(8,32767,15,0,0,0);
        // A second write while busy/pending output must be rejected without advancing history.
        write_reg(8,123,15,0,0,2);
        wait_valid();
        write_reg(8,456,15,0,0,2);
        read_reg(12,0,value); check_value(value,-32'sd42);
        read_reg(12,2,value); // A result can be consumed exactly once.
        read_reg(16,0,value); check_value(value,1);
        read_reg(20,0,value); check_value(value,16);
        write_reg(0,1,1,0,0,0);
        // A read can progress independently while a write address waits for data.
        send_aw(0,0);
        read_reg(24,0,value); check_value(value,32'h46495210);
        send_w(1,1,0);
        while(!s_axi_bvalid) @(negedge s_axi_aclk);
        s_axi_bready=1; @(negedge s_axi_aclk); s_axi_bready=0;

        f=$fopen("data/test_vectors.txt","r");
        log_f=$fopen("results/axi_samples.csv","w");
        if(!f || !log_f) $fatal(1,"Cannot open test files");
        $fdisplay(log_f,"case_id,sample_index,input,output_rtl,output_reference");
        parsed=$fscanf(f,"%d\n",total);
        if(parsed!=1) $fatal(1,"Invalid vector count");
        while(count<total) begin
            parsed=$fscanf(f,"%d %d %d %d\n",case_id,index,x,expected);
            if(parsed!=4) $fatal(1,"Malformed vector");
            if(case_id!=previous_case) begin
                if(previous_case>=0) begin
                    read_reg(16,0,value); check_value(value,case_length);
                    read_reg(20,0,value); check_value(value,16*case_length);
                end
                write_reg(0,1,15,0,0,0); previous_case=case_id; case_length=0;
            end
            write_reg(8,x,15,index%3,(index+1)%3,0);
            wait_valid();
            read_reg(12,0,value);
            if($signed(value)!==expected)
                $fatal(1,"AXI mismatch case=%0d n=%0d expected=%0d got=%0d",case_id,index,expected,$signed(value));
            $fdisplay(log_f,"%0d,%0d,%0d,%0d,%0d",case_id,index,x,$signed(value),expected);
            case_length=case_length+1; count=count+1;
        end
        read_reg(16,0,value); check_value(value,case_length);
        read_reg(20,0,value); check_value(value,16*case_length);
        // Soft reset must discard an unconsumed result and its history.
        write_reg(8,32767,15,0,0,0); wait_valid();
        write_reg(0,1,15,0,0,0);
        read_reg(4,0,value); check_value(value,4);
        write_reg(8,0,15,0,0,0); wait_valid();
        read_reg(12,0,value); check_value(value,0);
        $fclose(f); $fclose(log_f);
        $display("PASS: AXI %0d vectors; %0d transactions; AW/W ordering, B/R stalls, errors, reset and counters",count,checks);
        $finish;
    end
endmodule
