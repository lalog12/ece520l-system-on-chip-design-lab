`timescale 1ns/1ps
// Single-outstanding AXI4-Lite slave. AW and W are buffered independently.
module fir_axi (
    input wire s_axi_aclk,
    input wire s_axi_aresetn,
    input wire [31:0] s_axi_awaddr,
    input wire [2:0] s_axi_awprot,
    input wire s_axi_awvalid,
    output wire s_axi_awready,
    input wire [31:0] s_axi_wdata,
    input wire [3:0] s_axi_wstrb,
    input wire s_axi_wvalid,
    output wire s_axi_wready,
    output reg [1:0] s_axi_bresp,
    output reg s_axi_bvalid,
    input wire s_axi_bready,
    input wire [31:0] s_axi_araddr,
    input wire [2:0] s_axi_arprot,
    input wire s_axi_arvalid,
    output wire s_axi_arready,
    output reg [31:0] s_axi_rdata,
    output reg [1:0] s_axi_rresp,
    output reg s_axi_rvalid,
    input wire s_axi_rready
);
    // A 32-bit AXI slave receives full physical addresses from the interconnect.
    // Keep this base synchronized with vivado/build.tcl and software/main.c.
    localparam [31:0] BASE_ADDRESS=32'h43c00000;
    localparam [31:0] CONTROL=BASE_ADDRESS, STATUS=BASE_ADDRESS+4,
                      INPUT_DATA=BASE_ADDRESS+8, OUTPUT_DATA=BASE_ADDRESS+12,
                      SAMPLE_COUNT=BASE_ADDRESS+16, MAC_CYCLES=BASE_ADDRESS+20,
                      ID=BASE_ADDRESS+24;
    reg aw_pending, w_pending;
    reg [31:0] awaddr, wdata;
    reg [3:0] wstrb;
    reg soft_reset, sample_valid, result_ready;
    reg signed [15:0] sample_data;
    wire core_ready, core_valid, core_busy;
    wire signed [15:0] core_result;
    reg [31:0] sample_count, mac_cycles;
    wire ready_for_sample = core_ready && !sample_valid && !soft_reset;

    fir_core core (
        .clk(s_axi_aclk), .resetn(s_axi_aresetn && !soft_reset),
        .in_valid(sample_valid), .in_ready(core_ready), .in_data(sample_data),
        .out_valid(core_valid), .out_ready(result_ready),
        .out_data(core_result), .busy(core_busy)
    );

    assign s_axi_awready = s_axi_aresetn && !aw_pending && !s_axi_bvalid;
    assign s_axi_wready = s_axi_aresetn && !w_pending && !s_axi_bvalid;
    assign s_axi_arready = s_axi_aresetn && !s_axi_rvalid;

    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            aw_pending <= 0; w_pending <= 0;
            awaddr <= 0; wdata <= 0; wstrb <= 0;
            s_axi_bvalid <= 0; s_axi_bresp <= 0;
            s_axi_rvalid <= 0; s_axi_rresp <= 0; s_axi_rdata <= 0;
            soft_reset <= 0; sample_valid <= 0; sample_data <= 0;
            result_ready <= 0; sample_count <= 0; mac_cycles <= 0;
        end else begin
            soft_reset <= 0;
            sample_valid <= 0;
            result_ready <= 0;
            if (core_busy && !soft_reset) mac_cycles <= mac_cycles + 1'b1;
            if (s_axi_awvalid && s_axi_awready) begin
                aw_pending <= 1; awaddr <= s_axi_awaddr;
            end
            if (s_axi_wvalid && s_axi_wready) begin
                w_pending <= 1; wdata <= s_axi_wdata; wstrb <= s_axi_wstrb;
            end
            if (s_axi_bvalid && s_axi_bready) s_axi_bvalid <= 0;
            if (aw_pending && w_pending && !s_axi_bvalid) begin
                aw_pending <= 0; w_pending <= 0;
                s_axi_bvalid <= 1; s_axi_bresp <= 2'b00;
                case (awaddr)
                    CONTROL: begin
                        // Only bit 0 is defined. Byte 0 must be enabled.
                        if (wstrb[0] && (wdata[7:1] != 0)) s_axi_bresp <= 2'b10;
                        else if (wstrb[0] && wdata[0]) begin
                            soft_reset <= 1;
                            sample_count <= 0; mac_cycles <= 0;
                        end
                    end
                    INPUT_DATA: begin
                        if (wstrb == 0) begin end // AXI null write: no effect
                        else if ((wstrb[1:0] != 2'b11) || !ready_for_sample)
                            s_axi_bresp <= 2'b10;
                        else begin
                            sample_data <= wdata[15:0]; sample_valid <= 1;
                            sample_count <= sample_count + 1'b1;
                        end
                    end
                    default: s_axi_bresp <= 2'b10;
                endcase
            end
            if (s_axi_rvalid && s_axi_rready) s_axi_rvalid <= 0;
            if (s_axi_arvalid && s_axi_arready) begin
                s_axi_rvalid <= 1; s_axi_rresp <= 2'b00;
                s_axi_rdata <= 0;
                case (s_axi_araddr)
                    CONTROL: s_axi_rdata <= 0;
                    STATUS: s_axi_rdata <= {29'b0, ready_for_sample,
                                           (core_valid && !result_ready && !soft_reset),
                                           (core_busy || sample_valid || soft_reset)};
                    OUTPUT_DATA: begin
                        if (core_valid && !result_ready && !soft_reset) begin
                            s_axi_rdata <= {{16{core_result[15]}}, core_result};
                            result_ready <= 1;
                        end else s_axi_rresp <= 2'b10;
                    end
                    SAMPLE_COUNT: s_axi_rdata <= sample_count;
                    MAC_CYCLES: s_axi_rdata <= mac_cycles;
                    ID: s_axi_rdata <= 32'h46495210;
                    default: s_axi_rresp <= 2'b10;
                endcase
            end
        end
    end
endmodule
