`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 01:58:24 PM
// Design Name: 
// Module Name: tb_spi_master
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


module tb_spi_master;

    reg sys_clk = 1'b0;
    reg sys_rst_n = 1'b1;
    reg spi_en = 1'b0;
    reg [7:0] clk_div = 8'd0;
    reg start = 1'b0;
    reg [15:0] tx_data = 16'd0;
    reg miso = 1'b0;
    wire cs_n;
    wire sclk;
    wire mosi;
    wire [15:0] rx_data;
    wire busy;
    wire done;
    

    
    spi_master DUT_spi_master(
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .spi_en(spi_en),
        .clk_div(clk_div[7:0]),
        .start(start),
        .tx_data(tx_data[15:0]),
        .miso(miso),
        .cs_n(cs_n),
        .sclk(sclk),
        .mosi(mosi),
        .rx_data(rx_data),
        .busy(busy),
        .done(done)
    );
    
    always #5 sys_clk = ~sys_clk;
    
    reg [15:0] miso_data = 16'h1940;
integer i;

initial begin
    // 1. Reset for five clock cycles.
    sys_rst_n = 0;
    #50;
    sys_rst_n = 1;

    // 2. Start the first transfer.
    clk_div = 8'd2;
    spi_en = 1;
    tx_data = 16'hA5C3;
    start = 1;
    #10;
    start = 0;

    // 3. Drive MISO with 1940, MSB first.
    for (i = 15; i >= 0; i = i - 1) begin
        @(negedge sclk);
        miso = miso_data[i];

        // 4. Pulse start while busy.
        if (i == 11) begin
            @(negedge sys_clk);
            start = 1;
            #10;
            start = 0;
        end
    end

    @(negedge done);

    // 5. Wait five idle cycles, then start the second transfer.
    #50;
    @(negedge sys_clk);
    start = 1;
    #10;
    start = 0;

    for (i = 15; i >= 0; i = i - 1) begin
        @(negedge sclk);
        miso = miso_data[i];
    end

    @(negedge done);
    #50;

    // 6. Pulse start while disabled.
    @(negedge sys_clk);
    spi_en = 0;
    start = 1;
    #10;
    start = 0;

    #200;
    $finish;
end
    
endmodule
