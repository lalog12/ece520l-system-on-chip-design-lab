`timescale 1ns / 1ps
// done
module spi_clk_div(
    input sys_clk,
    input sys_rst_n,
    input [7:0] clk_div, 
    input en,
    output reg fall_en,
    output reg rise_en
    );
    
    
    reg phase = 0;
    reg [7:0] cnt = 0;
    
    always @(posedge sys_clk) begin
        if (~sys_rst_n) begin
            fall_en <= 0;
            rise_en <= 0;
            cnt <= 0;
            phase <= 0;
        end
        else if (~en) begin
            cnt <= 0;
            phase <= 0;
            fall_en <= 0;
            rise_en <= 0;
        end
        else begin
            cnt <=  cnt + 1;
            if ((cnt >= clk_div) && phase) begin
                rise_en <= 1'b1;
                fall_en <= 1'b0;
                cnt <= 0;
                phase <= ~phase;
            end
            else if ((cnt >= clk_div) && ~phase) begin
                fall_en <= 1'b1;
                rise_en <= 1'b0;
                cnt <= 0;
                phase <= ~phase;
            end
            else begin
                rise_en <= 1'b0;
                fall_en <= 1'b0;
            end
        end
    end
endmodule
