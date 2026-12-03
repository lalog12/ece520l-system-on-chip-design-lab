`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 03:01:09 PM
// Design Name: 
// Module Name: tb_spi_shift_reg
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_spi_shift_reg #(
    parameter PERIOD = 10
);

    reg sys_clk = 0;
    reg sys_rst_n = 1;
    reg fall_en = 0;
    reg rise_en = 0; 
    reg load = 0;
    reg[15:0] tx_data = 16'd0;
    reg miso = 0;
    reg [15:0] latch_rx = 16'd0;
    wire mosi;
    wire [15:0] rx_data;
    
    integer i = 0;
    
    spi_shift_reg DUT_SPI_SR(
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .fall_en(fall_en),
        .rise_en(rise_en),
        .load(load),
        .tx_data(tx_data[15:0]),
        .miso(miso),
        .latch_rx(latch_rx[15:0]),
        .mosi(mosi),
        .rx_data(rx_data[15:0])
    );
    
    always #(PERIOD / 2) sys_clk  = ~sys_clk;
    
    initial begin
        sys_rst_n = 0;
        #50;
        sys_rst_n = 1;
        tx_data = 16'hA5C3;
        #10;
        load = 1;
        #10;
        load = 0;
        #10;
        miso = 1;
        for (i = 0; i < 8; i = i + 1) begin
            fall_en = 1;
            rise_en = 0;
            #10;
            rise_en = 1;
            fall_en = 0;
            #10;
        
        end
        miso = 0;
        for (i = 0; i < 8; i = i + 1) begin
            fall_en = 1;
            rise_en = 0;
            #10;
            rise_en = 1;
            fall_en = 0;
            #10;
        
        end
        
        rise_en = 0;
        fall_en = 0;
        latch_rx = 1;
        #10;
        latch_rx = 0;  
    end
endmodule