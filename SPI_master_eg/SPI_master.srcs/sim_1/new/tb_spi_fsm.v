`timescale 1ns / 1ps

module tb_spi_fsm;
    
    reg sys_clk = 0;
    reg sys_rst_n = 1;
    reg spi_en = 0;
    reg start = 0;
    reg fall_en = 0;
    reg rise_en = 0;
    wire sclk;
    wire clk_div_en;
    wire load;
    wire latch_rx;
    wire assert_cs;
    wire deassert_cs;
    wire busy;
    wire done;
    
    integer i = 0;
    
    always #5 sys_clk = ~sys_clk;    
    
    spi_fsm DUT_spi_fsm(
          .sys_clk(sys_clk),
          .sys_rst_n(sys_rst_n),
          .spi_en(spi_en),
          .start(start),
          .fall_en(fall_en),
          .rise_en(rise_en),
          .sclk(sclk),
          .clk_div_en(clk_div_en),
          .load(load),
          .latch_rx(latch_rx),
          .assert_cs(assert_cs),
          .deassert_cs(deassert_cs),
          .busy(busy),
          .done(done)
    );
   
    initial begin
        sys_rst_n = 1'b0;
        #50; 
        sys_rst_n = 1'b1;
        
        #10;
        
        spi_en = 1;
        start = 1;
        #10;
        start = 0;
        spi_en = 0;
        #50;

        start = 1;
        spi_en = 1;
        
        #20;
        spi_en = 0;
        start = 0;
        
        for (i = 0; i < 16; i = i + 1) begin
            fall_en = 1;
            rise_en = 0;
            #10;
            rise_en = 1;
            fall_en = 0;
            #10;
        end

        rise_en = 0;
        fall_en = 0;
    end

endmodule