`timescale 1ns/1ps
// One signed 16x16 multiplier, reused for 16 MAC cycles per sample.
module fir_core (
    input wire clk,
    input wire resetn,
    input wire in_valid,
    output wire in_ready,
    input wire signed [15:0] in_data,
    output reg out_valid,
    input wire out_ready,
    output reg signed [15:0] out_data,
    output reg busy
);
    reg signed [15:0] history [0:15];
    reg [4:0] tap;
    reg signed [39:0] accumulator;
    integer i;

    function signed [15:0] coefficient;
        input [4:0] index;
        begin
            case (index)
                `include "fir_coefficients.vh"
                default: coefficient = 16'sd0;
            endcase
        end
    endfunction

    wire signed [31:0] product = history[tap[3:0]] * coefficient(tap);
    wire signed [39:0] sum = accumulator + {{8{product[31]}}, product};

    function signed [15:0] quantize;
        input signed [39:0] value;
        reg signed [40:0] extended_value;
        reg signed [40:0] magnitude;
        reg signed [40:0] rounded;
        begin
            extended_value = {value[39], value};
            magnitude = (extended_value < 0) ? -extended_value : extended_value;
            rounded = (magnitude + 41'sd16384) >>> 15;
            if (extended_value < 0) rounded = -rounded;
            if (rounded > 41'sd32767) quantize = 16'sh7fff;
            else if (rounded < -41'sd32768) quantize = 16'sh8000;
            else quantize = rounded[15:0];
        end
    endfunction

    assign in_ready = !busy && !out_valid;

    always @(posedge clk) begin
        if (!resetn) begin
            for (i=0; i<16; i=i+1) history[i] <= 16'sd0;
            tap <= 0;
            accumulator <= 0;
            out_data <= 0;
            out_valid <= 0;
            busy <= 0;
        end else begin
            if (out_valid && out_ready) out_valid <= 0;
            if (in_valid && in_ready) begin
                for (i=15; i>0; i=i-1) history[i] <= history[i-1];
                history[0] <= in_data;
                accumulator <= 0;
                tap <= 0;
                busy <= 1;
            end else if (busy) begin
                accumulator <= sum;
                if (tap == 15) begin
                    out_data <= quantize(sum);
                    out_valid <= 1;
                    busy <= 0;
                end else tap <= tap + 1'b1;
            end
        end
    end
endmodule
