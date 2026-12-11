`timescale 1ns / 1ps

module spi_shift_reg(
    input sys_clk,
    input sys_rst_n,
    input fall_en,
    input rise_en, 
    input load,
    input [15:0] tx_data,
    input miso,
    input latch_rx,
    output reg mosi,
    output reg [15:0] rx_data
    );
    
    reg [15:0] tx_sr = 0;
    reg [15:0] rx_sr = 0;

    // ????
    always @(posedge sys_clk) begin
    
        if (~sys_rst_n) begin 
            mosi <= 0;
            rx_data <= 0;
            tx_sr <= 0;
            rx_sr <= 0;
        end
        else begin
        
            if (rise_en) begin
                rx_sr <= {rx_sr[14:0], miso};
            end
            
            if (latch_rx) begin
                rx_data[15:0] <= rx_sr[15:0];
            end
            
            if (fall_en && ~load) begin
                mosi <= tx_sr[15];
                tx_sr <= {tx_sr[14:0], 1'd0};
            end 
            
            if (load) begin
                tx_sr <= tx_data;
            end
        
        end
        
    end
endmodule