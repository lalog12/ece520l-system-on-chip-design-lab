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
    output wire signed [15:0] out_data,
    output reg busy
);
    reg signed [15:0] history [0:15];
    reg [3:0] tap;
    wire [3:0] next_tap = tap + 4'd1;
    reg signed [15:0] sample_operand, coefficient_operand;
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

    wire signed [31:0] product = sample_operand * coefficient_operand;
    wire signed [39:0] sum = accumulator + {{8{product[31]}}, product};

    function signed [15:0] quantize;
        input signed [39:0] value;
        reg signed [24:0] whole;
        reg increment;
        begin
            // Whole is the floor. At exactly half, only positive values round up.
            whole = value[39:15];
            increment = value[14] && (!value[39] || (|value[13:0]));
            if (whole >= 25'sd32767) quantize = 16'sh7fff;
            else if (whole < -25'sd32768) quantize = 16'sh8000;
            else quantize = whole[15:0] + {15'b0, increment};
        end
    endfunction

    assign in_ready = !busy && !out_valid;
    // The registered final sum stays stable until the next input is accepted.
    assign out_data = quantize(accumulator);

    always @(posedge clk) begin
        if (!resetn) begin
            for (i=0; i<16; i=i+1) history[i] <= 16'sd0;
            tap <= 0;
            accumulator <= 0;
            sample_operand <= 0;
            coefficient_operand <= 0;
            out_valid <= 0;
            busy <= 0;
        end else begin
            if (out_valid && out_ready) out_valid <= 0;
            if (in_valid && in_ready) begin
                for (i=15; i>0; i=i-1) history[i] <= history[i-1];
                history[0] <= in_data;
                sample_operand <= in_data;
                coefficient_operand <= coefficient(5'd0);
                accumulator <= 0;
                tap <= 0;
                busy <= 1;
            end else if (busy) begin
                accumulator <= sum;
                if (tap == 4'd15) begin
                    out_valid <= 1;
                    busy <= 0;
                end else begin
                    // Fetch the next operands alongside the current MAC.
                    sample_operand <= history[next_tap];
                    coefficient_operand <= coefficient({1'b0, next_tap});
                    tap <= next_tap;
                end
            end
        end
    end
endmodule
