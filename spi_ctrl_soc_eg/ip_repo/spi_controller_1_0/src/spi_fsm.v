`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 05:18:46 PM
// Design Name: 
// Module Name: spi_fsm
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


module spi_fsm(
    input wire sys_clk,
    input wire sys_rst_n,
    input wire spi_en,
    input wire start,
    input wire fall_en,
    input wire rise_en,
    output reg sclk,
    output reg clk_div_en,
    output reg load,
    output reg latch_rx,
    output reg assert_cs,
    output reg deassert_cs,
    output reg busy,
    output reg done
    );
    
    localparam [1:0] IDLE = 2'b00,
                     TRANSFER = 2'b01,
                     DONE = 2'b10;
                     
    reg [1:0] current_state = 2'd0, next_state = 2'd0;
    reg [4:0] cnt = 5'd0;
    
    wire idle_to_transfer;
    assign idle_to_transfer = spi_en & start;
    

always @(posedge sys_clk) begin
    if (!sys_rst_n) begin
        current_state <= IDLE;
        cnt           <= 5'd0;
        sclk          <= 1'b1;
        load          <= 1'b0;
        assert_cs     <= 1'b0;
        latch_rx      <= 1'b0;
    end
    else begin
        current_state <= next_state;

        load <= (current_state == IDLE) && idle_to_transfer;
        assert_cs <= (current_state == IDLE) && idle_to_transfer;


        latch_rx <= (current_state == TRANSFER) && rise_en && (cnt == 5'd15);

        if (current_state == IDLE)
            cnt <= 5'd0;
        else if ((current_state == TRANSFER) && rise_en)
            cnt <= cnt + 5'd1;

        if (current_state != TRANSFER)
            sclk <= 1'b1;
        else if (rise_en)
            sclk <= 1'b1;
        else if (fall_en)
            sclk <= 1'b0;
    end
end

always @(*) begin
    next_state = current_state;
    busy = (current_state == TRANSFER) || (current_state == DONE);
    clk_div_en = (current_state == TRANSFER);
    done = (current_state == DONE);
    deassert_cs = (current_state == DONE);

    case (current_state)
        IDLE: begin
            if (idle_to_transfer)
                next_state = TRANSFER;
        end

        TRANSFER: begin
            if (rise_en && (cnt == 5'd15))
                next_state = DONE;
        end

        DONE: begin
            next_state = IDLE;
        end

        default: next_state = IDLE;
    endcase
end
endmodule
