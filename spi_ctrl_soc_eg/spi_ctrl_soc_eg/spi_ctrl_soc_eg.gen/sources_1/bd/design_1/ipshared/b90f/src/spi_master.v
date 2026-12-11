`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 01:11:31 PM
// Design Name: 
// Module Name: spi_master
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


module spi_master(
    input wire sys_clk,
    input wire sys_rst_n,
    input wire spi_en, // -> passed to FSM
    input wire [7:0] clk_div,
    input wire start,
    input wire [15:0] tx_data,
    input wire miso,
    output wire cs_n,
    output wire sclk,
    output wire mosi,
    output wire [15:0] rx_data,
    output wire busy,
    output wire done
    );
    
    wire fall_en;
    wire rise_en;
    wire clk_div_en;
    wire load;
    wire latch_rx;
    wire assert_cs;
    wire deassert_cs;
    
    
    spi_clk_div spi_clk_div_1(
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .clk_div(clk_div[7:0]),
        .en(clk_div_en),
        .fall_en(fall_en),
        .rise_en(rise_en)
    );
    
    spi_fsm spi_fsm_1(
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
    
    spi_cs_ctrl spi_cs_ctrl_1(
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .assert_cs(assert_cs),
        .deassert_cs(deassert_cs),
        .cs_n(cs_n)
    );
    
    spi_shift_reg spi_shift_reg_1(
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .fall_en(fall_en),
        .rise_en(rise_en),
        .load(load),
        .tx_data(tx_data[15:0]),
        .miso(miso),
        .latch_rx(latch_rx),
        .mosi(mosi),
        .rx_data(rx_data[15:0])
    );
    
endmodule
