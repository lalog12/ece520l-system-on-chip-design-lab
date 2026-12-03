`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 05:01:48 PM
// Design Name: 
// Module Name: tb_spi_cs_ctrl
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


module tb_spi_cs_ctrl #(
    parameter PERIOD = 10
    );
    
    reg sys_clk = 0;
    reg sys_rst_n = 1;
    reg assert_cs = 0;
    reg deassert_cs = 0;
    wire cs_n;
    
    
    
    
    spi_cs_ctrl DUT_spi_cs_ctrl(
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .assert_cs(assert_cs),
        .deassert_cs(deassert_cs),
        .cs_n(cs_n)
    );
    
    always #(PERIOD / 2) sys_clk = ~sys_clk;
    
    initial begin
        sys_rst_n = 0;
        
        #(PERIOD * 5);
        
        sys_rst_n = 1;
        
        #(PERIOD);
        
        assert_cs = 1;
        
        #(PERIOD);
        
        assert_cs = 0;
        
        #(PERIOD * 6);
        
        deassert_cs = 1;
        
        #(PERIOD);
        
        deassert_cs = 0;
       
        
        
    end
    
    
endmodule
