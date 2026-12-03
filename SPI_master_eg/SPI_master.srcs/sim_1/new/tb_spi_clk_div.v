`timescale 1ns / 1ps
// done
module tb_spi_clk_div;

reg sys_clk = 0;
reg sys_rst_n = 1;
reg [7:0] clk_div = 0;
reg en = 0;
wire fall_en;
wire rise_en;

always #5 sys_clk = ~sys_clk;

spi_clk_div DUT(
    .sys_clk(sys_clk),
    .sys_rst_n(sys_rst_n),
    .clk_div(clk_div),
    .en(en),
    .fall_en(fall_en),
    .rise_en(rise_en)
    );

initial begin
    sys_rst_n = 0;
    
    #50;
    
    sys_rst_n = 1;
    
    en = 1;
    clk_div = 8'd0;
    
    #100;
    
    en = 0;
    
    
end

endmodule
