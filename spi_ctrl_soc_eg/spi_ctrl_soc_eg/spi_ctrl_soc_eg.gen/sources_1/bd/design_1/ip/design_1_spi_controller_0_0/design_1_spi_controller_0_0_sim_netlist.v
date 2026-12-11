// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Sun Dec  6 16:18:00 2026
// Host        : TABLET-9UARK71U running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/eduar/Documents/GitHub/school/ece520l/spi_ctrl_soc_eg/spi_ctrl_soc_eg/spi_ctrl_soc_eg.gen/sources_1/bd/design_1/ip/design_1_spi_controller_0_0/design_1_spi_controller_0_0_sim_netlist.v
// Design      : design_1_spi_controller_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_spi_controller_0_0,spi_controller_v1_0,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "spi_controller_v1_0,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module design_1_spi_controller_0_0
   (sclk,
    cs_n,
    mosi,
    miso,
    s00_axi_aclk,
    s00_axi_aresetn,
    s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_awready,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid,
    s00_axi_rready);
  output sclk;
  output cs_n;
  output mosi;
  input miso;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s00_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S00_AXI_RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) input [4:0]s00_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]s00_axi_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input s00_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output s00_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]s00_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]s00_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input s00_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output s00_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]s00_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output s00_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input s00_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [4:0]s00_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]s00_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input s00_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output s00_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]s00_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]s00_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output s00_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 8, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input s00_axi_rready;

  wire \<const0> ;
  wire cs_n;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [4:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [4:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [28:0]\^s00_axi_rdata ;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;

  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rdata[31] = \<const0> ;
  assign s00_axi_rdata[30] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[29] = \<const0> ;
  assign s00_axi_rdata[28] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[27] = \<const0> ;
  assign s00_axi_rdata[26] = \<const0> ;
  assign s00_axi_rdata[25] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[24] = \<const0> ;
  assign s00_axi_rdata[23] = \<const0> ;
  assign s00_axi_rdata[22] = \<const0> ;
  assign s00_axi_rdata[21] = \<const0> ;
  assign s00_axi_rdata[20] = \<const0> ;
  assign s00_axi_rdata[19] = \<const0> ;
  assign s00_axi_rdata[18] = \<const0> ;
  assign s00_axi_rdata[17] = \<const0> ;
  assign s00_axi_rdata[16] = \<const0> ;
  assign s00_axi_rdata[15:0] = \^s00_axi_rdata [15:0];
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_spi_controller_0_0_spi_controller_v1_0 inst
       (.S_AXI_ARREADY(s00_axi_arready),
        .S_AXI_AWREADY(s00_axi_awready),
        .S_AXI_WREADY(s00_axi_wready),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[4:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[4:2]),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata({\^s00_axi_rdata [28],\^s00_axi_rdata [15:0]}),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata[15:0]),
        .s00_axi_wstrb(s00_axi_wstrb[1:0]),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk));
endmodule

(* ORIG_REF_NAME = "spi_clk_div" *) 
module design_1_spi_controller_0_0_spi_clk_div
   (fall_en,
    E,
    rise_en_reg_0,
    s00_axi_aclk,
    clk_div_en,
    fall_en1_carry_0,
    rise_en_reg_1,
    s00_axi_aresetn);
  output fall_en;
  output [0:0]E;
  output [0:0]rise_en_reg_0;
  input s00_axi_aclk;
  input clk_div_en;
  input [7:0]fall_en1_carry_0;
  input rise_en_reg_1;
  input s00_axi_aresetn;

  wire [0:0]E;
  wire clk_div_en;
  wire \cnt[7]_i_1_n_0 ;
  wire \cnt[7]_i_3_n_0 ;
  wire [7:0]cnt_reg;
  wire fall_en;
  wire fall_en1;
  wire [7:0]fall_en1_carry_0;
  wire fall_en1_carry_i_1_n_0;
  wire fall_en1_carry_i_2_n_0;
  wire fall_en1_carry_i_3_n_0;
  wire fall_en1_carry_i_4_n_0;
  wire fall_en1_carry_i_5_n_0;
  wire fall_en1_carry_i_6_n_0;
  wire fall_en1_carry_i_7_n_0;
  wire fall_en1_carry_i_8_n_0;
  wire fall_en1_carry_n_1;
  wire fall_en1_carry_n_2;
  wire fall_en1_carry_n_3;
  wire fall_en_i_1_n_0;
  wire [7:0]p_0_in__0;
  wire phase_i_1_n_0;
  wire phase_reg_n_0;
  wire rise_en_i_1_n_0;
  wire [0:0]rise_en_reg_0;
  wire rise_en_reg_1;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire [3:0]NLW_fall_en1_carry_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \cnt[0]_i_1 
       (.I0(cnt_reg[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \cnt[1]_i_1 
       (.I0(cnt_reg[0]),
        .I1(cnt_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \cnt[2]_i_1__0 
       (.I0(cnt_reg[0]),
        .I1(cnt_reg[1]),
        .I2(cnt_reg[2]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \cnt[3]_i_1__0 
       (.I0(cnt_reg[3]),
        .I1(cnt_reg[0]),
        .I2(cnt_reg[1]),
        .I3(cnt_reg[2]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \cnt[4]_i_1 
       (.I0(cnt_reg[4]),
        .I1(cnt_reg[2]),
        .I2(cnt_reg[1]),
        .I3(cnt_reg[0]),
        .I4(cnt_reg[3]),
        .O(p_0_in__0[4]));
  LUT2 #(
    .INIT(4'h8)) 
    \cnt[4]_i_2 
       (.I0(E),
        .I1(clk_div_en),
        .O(rise_en_reg_0));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \cnt[5]_i_1 
       (.I0(cnt_reg[5]),
        .I1(cnt_reg[3]),
        .I2(cnt_reg[0]),
        .I3(cnt_reg[1]),
        .I4(cnt_reg[2]),
        .I5(cnt_reg[4]),
        .O(p_0_in__0[5]));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \cnt[6]_i_1 
       (.I0(cnt_reg[6]),
        .I1(cnt_reg[4]),
        .I2(\cnt[7]_i_3_n_0 ),
        .I3(cnt_reg[3]),
        .I4(cnt_reg[5]),
        .O(p_0_in__0[6]));
  LUT4 #(
    .INIT(16'hFBFF)) 
    \cnt[7]_i_1 
       (.I0(fall_en1),
        .I1(clk_div_en),
        .I2(rise_en_reg_1),
        .I3(s00_axi_aresetn),
        .O(\cnt[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \cnt[7]_i_2 
       (.I0(cnt_reg[7]),
        .I1(cnt_reg[5]),
        .I2(cnt_reg[3]),
        .I3(\cnt[7]_i_3_n_0 ),
        .I4(cnt_reg[4]),
        .I5(cnt_reg[6]),
        .O(p_0_in__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \cnt[7]_i_3 
       (.I0(cnt_reg[2]),
        .I1(cnt_reg[1]),
        .I2(cnt_reg[0]),
        .O(\cnt[7]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[0]),
        .Q(cnt_reg[0]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[1]),
        .Q(cnt_reg[1]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[2]),
        .Q(cnt_reg[2]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[3]),
        .Q(cnt_reg[3]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[4]),
        .Q(cnt_reg[4]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[5]),
        .Q(cnt_reg[5]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[6]),
        .Q(cnt_reg[6]),
        .R(\cnt[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[7]),
        .Q(cnt_reg[7]),
        .R(\cnt[7]_i_1_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 fall_en1_carry
       (.CI(1'b0),
        .CO({fall_en1,fall_en1_carry_n_1,fall_en1_carry_n_2,fall_en1_carry_n_3}),
        .CYINIT(1'b1),
        .DI({fall_en1_carry_i_1_n_0,fall_en1_carry_i_2_n_0,fall_en1_carry_i_3_n_0,fall_en1_carry_i_4_n_0}),
        .O(NLW_fall_en1_carry_O_UNCONNECTED[3:0]),
        .S({fall_en1_carry_i_5_n_0,fall_en1_carry_i_6_n_0,fall_en1_carry_i_7_n_0,fall_en1_carry_i_8_n_0}));
  LUT4 #(
    .INIT(16'h22B2)) 
    fall_en1_carry_i_1
       (.I0(cnt_reg[7]),
        .I1(fall_en1_carry_0[7]),
        .I2(cnt_reg[6]),
        .I3(fall_en1_carry_0[6]),
        .O(fall_en1_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    fall_en1_carry_i_2
       (.I0(cnt_reg[5]),
        .I1(fall_en1_carry_0[5]),
        .I2(cnt_reg[4]),
        .I3(fall_en1_carry_0[4]),
        .O(fall_en1_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    fall_en1_carry_i_3
       (.I0(cnt_reg[3]),
        .I1(fall_en1_carry_0[3]),
        .I2(cnt_reg[2]),
        .I3(fall_en1_carry_0[2]),
        .O(fall_en1_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    fall_en1_carry_i_4
       (.I0(cnt_reg[1]),
        .I1(fall_en1_carry_0[1]),
        .I2(cnt_reg[0]),
        .I3(fall_en1_carry_0[0]),
        .O(fall_en1_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    fall_en1_carry_i_5
       (.I0(fall_en1_carry_0[7]),
        .I1(cnt_reg[7]),
        .I2(fall_en1_carry_0[6]),
        .I3(cnt_reg[6]),
        .O(fall_en1_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    fall_en1_carry_i_6
       (.I0(fall_en1_carry_0[5]),
        .I1(cnt_reg[5]),
        .I2(fall_en1_carry_0[4]),
        .I3(cnt_reg[4]),
        .O(fall_en1_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    fall_en1_carry_i_7
       (.I0(fall_en1_carry_0[3]),
        .I1(cnt_reg[3]),
        .I2(fall_en1_carry_0[2]),
        .I3(cnt_reg[2]),
        .O(fall_en1_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    fall_en1_carry_i_8
       (.I0(fall_en1_carry_0[1]),
        .I1(cnt_reg[1]),
        .I2(fall_en1_carry_0[0]),
        .I3(cnt_reg[0]),
        .O(fall_en1_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00400000)) 
    fall_en_i_1
       (.I0(phase_reg_n_0),
        .I1(fall_en1),
        .I2(s00_axi_aresetn),
        .I3(rise_en_reg_1),
        .I4(clk_div_en),
        .O(fall_en_i_1_n_0));
  FDRE fall_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(fall_en_i_1_n_0),
        .Q(fall_en),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00600000)) 
    phase_i_1
       (.I0(phase_reg_n_0),
        .I1(fall_en1),
        .I2(s00_axi_aresetn),
        .I3(rise_en_reg_1),
        .I4(clk_div_en),
        .O(phase_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    phase_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(phase_i_1_n_0),
        .Q(phase_reg_n_0),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00800000)) 
    rise_en_i_1
       (.I0(fall_en1),
        .I1(phase_reg_n_0),
        .I2(clk_div_en),
        .I3(rise_en_reg_1),
        .I4(s00_axi_aresetn),
        .O(rise_en_i_1_n_0));
  FDRE rise_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rise_en_i_1_n_0),
        .Q(E),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "spi_controller_v1_0" *) 
module design_1_spi_controller_0_0_spi_controller_v1_0
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    s00_axi_rvalid,
    sclk,
    cs_n,
    mosi,
    s00_axi_bvalid,
    s00_axi_aclk,
    s00_axi_wdata,
    s00_axi_awaddr,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_araddr,
    s00_axi_arvalid,
    miso,
    s00_axi_aresetn,
    s00_axi_wstrb,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output S_AXI_ARREADY;
  output [16:0]s00_axi_rdata;
  output s00_axi_rvalid;
  output sclk;
  output cs_n;
  output mosi;
  output s00_axi_bvalid;
  input s00_axi_aclk;
  input [15:0]s00_axi_wdata;
  input [2:0]s00_axi_awaddr;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input miso;
  input s00_axi_aresetn;
  input [1:0]s00_axi_wstrb;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire cs_n;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [16:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;

  design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI spi_controller_v1_0_S00_AXI_inst
       (.S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WREADY(S_AXI_WREADY),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk));
endmodule

(* ORIG_REF_NAME = "spi_controller_v1_0_S00_AXI" *) 
module design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    s00_axi_rvalid,
    sclk,
    cs_n,
    mosi,
    s00_axi_bvalid,
    s00_axi_aclk,
    s00_axi_wdata,
    s00_axi_awaddr,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_araddr,
    s00_axi_arvalid,
    miso,
    s00_axi_aresetn,
    s00_axi_wstrb,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output S_AXI_ARREADY;
  output [16:0]s00_axi_rdata;
  output s00_axi_rvalid;
  output sclk;
  output cs_n;
  output mosi;
  output s00_axi_bvalid;
  input s00_axi_aclk;
  input [15:0]s00_axi_wdata;
  input [2:0]s00_axi_awaddr;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input miso;
  input s00_axi_aresetn;
  input [1:0]s00_axi_wstrb;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire [4:2]axi_araddr;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire \axi_araddr[4]_i_1_n_0 ;
  wire axi_arready0;
  wire \axi_awaddr[2]_i_1_n_0 ;
  wire \axi_awaddr[3]_i_1_n_0 ;
  wire \axi_awaddr[4]_i_1_n_0 ;
  wire axi_awready0;
  wire axi_bvalid_i_1_n_0;
  wire \axi_rdata[15]_i_2_n_0 ;
  wire axi_rvalid_i_1_n_0;
  wire axi_wready0;
  wire capture_rx_next;
  wire [7:0]clk_div;
  wire \clk_div[7]_i_2_n_0 ;
  wire clk_div_1;
  wire cs_n;
  wire done;
  wire done_latched;
  wire miso;
  wire mosi;
  wire p_0_in;
  wire [2:0]p_0_in_0;
  wire [15:7]p_1_in;
  wire [1:1]p_5_in;
  wire [30:0]reg_data_out;
  wire [15:0]rx_data_latched;
  wire \rx_data_latched_reg_n_0_[0] ;
  wire \rx_data_latched_reg_n_0_[10] ;
  wire \rx_data_latched_reg_n_0_[11] ;
  wire \rx_data_latched_reg_n_0_[12] ;
  wire \rx_data_latched_reg_n_0_[13] ;
  wire \rx_data_latched_reg_n_0_[14] ;
  wire \rx_data_latched_reg_n_0_[15] ;
  wire \rx_data_latched_reg_n_0_[1] ;
  wire \rx_data_latched_reg_n_0_[2] ;
  wire \rx_data_latched_reg_n_0_[3] ;
  wire \rx_data_latched_reg_n_0_[4] ;
  wire \rx_data_latched_reg_n_0_[5] ;
  wire \rx_data_latched_reg_n_0_[6] ;
  wire \rx_data_latched_reg_n_0_[7] ;
  wire \rx_data_latched_reg_n_0_[8] ;
  wire \rx_data_latched_reg_n_0_[9] ;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [16:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;
  wire slv_reg_rden;
  wire spi_en_i_1_n_0;
  wire spi_en_i_2_n_0;
  wire spi_master_inst_n_0;
  wire spi_master_inst_n_37;
  wire start;
  wire start_i_1_n_0;
  wire sw_rst_i_1_n_0;
  wire sw_rst_i_2_n_0;
  wire sw_rst_reg_n_0;
  wire [15:0]tx_data;

  LUT6 #(
    .INIT(64'hFFFF88880FFF8888)) 
    aw_en_i_1
       (.I0(s00_axi_bready),
        .I1(s00_axi_bvalid),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .I4(aw_en_reg_n_0),
        .I5(S_AXI_AWREADY),
        .O(aw_en_i_1_n_0));
  FDSE aw_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(p_0_in));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[2]_i_1 
       (.I0(s00_axi_araddr[0]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(axi_araddr[2]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[3]_i_1 
       (.I0(s00_axi_araddr[1]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(axi_araddr[3]),
        .O(\axi_araddr[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[4]_i_1 
       (.I0(s00_axi_araddr[2]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(axi_araddr[4]),
        .O(\axi_araddr[4]_i_1_n_0 ));
  FDRE \axi_araddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[2]_i_1_n_0 ),
        .Q(axi_araddr[2]),
        .R(p_0_in));
  FDRE \axi_araddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(axi_araddr[3]),
        .R(p_0_in));
  FDRE \axi_araddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[4]_i_1_n_0 ),
        .Q(axi_araddr[4]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h2)) 
    axi_arready_i_1
       (.I0(s00_axi_arvalid),
        .I1(S_AXI_ARREADY),
        .O(axi_arready0));
  FDRE axi_arready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(S_AXI_ARREADY),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'hEFFFFFFF20000000)) 
    \axi_awaddr[2]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(S_AXI_AWREADY),
        .I2(aw_en_reg_n_0),
        .I3(s00_axi_wvalid),
        .I4(s00_axi_awvalid),
        .I5(p_0_in_0[0]),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFFFFFFF20000000)) 
    \axi_awaddr[3]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(S_AXI_AWREADY),
        .I2(aw_en_reg_n_0),
        .I3(s00_axi_wvalid),
        .I4(s00_axi_awvalid),
        .I5(p_0_in_0[1]),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFFFFFFF20000000)) 
    \axi_awaddr[4]_i_1 
       (.I0(s00_axi_awaddr[2]),
        .I1(S_AXI_AWREADY),
        .I2(aw_en_reg_n_0),
        .I3(s00_axi_wvalid),
        .I4(s00_axi_awvalid),
        .I5(p_0_in_0[2]),
        .O(\axi_awaddr[4]_i_1_n_0 ));
  FDRE \axi_awaddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(p_0_in_0[0]),
        .R(p_0_in));
  FDRE \axi_awaddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(p_0_in_0[1]),
        .R(p_0_in));
  FDRE \axi_awaddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[4]_i_1_n_0 ),
        .Q(p_0_in_0[2]),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(s00_axi_aresetn),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    axi_awready_i_2
       (.I0(S_AXI_AWREADY),
        .I1(aw_en_reg_n_0),
        .I2(s00_axi_wvalid),
        .I3(s00_axi_awvalid),
        .O(axi_awready0));
  FDRE axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(S_AXI_AWREADY),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h0000FFFF80008000)) 
    axi_bvalid_i_1
       (.I0(s00_axi_awvalid),
        .I1(s00_axi_wvalid),
        .I2(S_AXI_AWREADY),
        .I3(S_AXI_WREADY),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(axi_bvalid_i_1_n_0));
  FDRE axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \axi_rdata[15]_i_2 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[4]),
        .O(\axi_rdata[15]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \axi_rdata[30]_i_1 
       (.I0(s00_axi_arvalid),
        .I1(S_AXI_ARREADY),
        .I2(s00_axi_rvalid),
        .O(slv_reg_rden));
  LUT3 #(
    .INIT(8'h01)) 
    \axi_rdata[30]_i_2 
       (.I0(axi_araddr[4]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .O(reg_data_out[30]));
  FDRE \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[0]),
        .Q(s00_axi_rdata[0]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[10]),
        .Q(s00_axi_rdata[10]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[11]),
        .Q(s00_axi_rdata[11]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[12]),
        .Q(s00_axi_rdata[12]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[13]),
        .Q(s00_axi_rdata[13]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[14]),
        .Q(s00_axi_rdata[14]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[15]),
        .Q(s00_axi_rdata[15]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[1]),
        .Q(s00_axi_rdata[1]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[2]),
        .Q(s00_axi_rdata[2]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[30]),
        .Q(s00_axi_rdata[16]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[3]),
        .Q(s00_axi_rdata[3]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[4]),
        .Q(s00_axi_rdata[4]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[5]),
        .Q(s00_axi_rdata[5]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[6]),
        .Q(s00_axi_rdata[6]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[7]),
        .Q(s00_axi_rdata[7]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[8]),
        .Q(s00_axi_rdata[8]),
        .R(p_0_in));
  FDRE \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[9]),
        .Q(s00_axi_rdata[9]),
        .R(p_0_in));
  LUT4 #(
    .INIT(16'h7444)) 
    axi_rvalid_i_1
       (.I0(s00_axi_rready),
        .I1(s00_axi_rvalid),
        .I2(S_AXI_ARREADY),
        .I3(s00_axi_arvalid),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(s00_axi_rvalid),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    axi_wready_i_1
       (.I0(S_AXI_WREADY),
        .I1(aw_en_reg_n_0),
        .I2(s00_axi_wvalid),
        .I3(s00_axi_awvalid),
        .O(axi_wready0));
  FDRE axi_wready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_wready0),
        .Q(S_AXI_WREADY),
        .R(p_0_in));
  FDRE capture_rx_next_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(done),
        .Q(capture_rx_next),
        .R(spi_master_inst_n_0));
  LUT5 #(
    .INIT(32'h08000000)) 
    \clk_div[7]_i_1 
       (.I0(s00_axi_wstrb[0]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\clk_div[7]_i_2_n_0 ),
        .I4(p_0_in_0[2]),
        .O(clk_div_1));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \clk_div[7]_i_2 
       (.I0(s00_axi_awvalid),
        .I1(s00_axi_wvalid),
        .I2(S_AXI_AWREADY),
        .I3(S_AXI_WREADY),
        .O(\clk_div[7]_i_2_n_0 ));
  FDRE \clk_div_reg[0] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[0]),
        .Q(clk_div[0]),
        .R(p_0_in));
  FDRE \clk_div_reg[1] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[1]),
        .Q(clk_div[1]),
        .R(p_0_in));
  FDRE \clk_div_reg[2] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[2]),
        .Q(clk_div[2]),
        .R(p_0_in));
  FDRE \clk_div_reg[3] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[3]),
        .Q(clk_div[3]),
        .R(p_0_in));
  FDRE \clk_div_reg[4] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[4]),
        .Q(clk_div[4]),
        .R(p_0_in));
  FDRE \clk_div_reg[5] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[5]),
        .Q(clk_div[5]),
        .R(p_0_in));
  FDRE \clk_div_reg[6] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[6]),
        .Q(clk_div[6]),
        .R(p_0_in));
  FDRE \clk_div_reg[7] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[7]),
        .Q(clk_div[7]),
        .R(p_0_in));
  FDRE done_latched_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(spi_master_inst_n_37),
        .Q(done_latched),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[0]),
        .Q(\rx_data_latched_reg_n_0_[0] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[10] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[10]),
        .Q(\rx_data_latched_reg_n_0_[10] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[11] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[11]),
        .Q(\rx_data_latched_reg_n_0_[11] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[12] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[12]),
        .Q(\rx_data_latched_reg_n_0_[12] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[13] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[13]),
        .Q(\rx_data_latched_reg_n_0_[13] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[14] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[14]),
        .Q(\rx_data_latched_reg_n_0_[14] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[15] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[15]),
        .Q(\rx_data_latched_reg_n_0_[15] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[1]),
        .Q(\rx_data_latched_reg_n_0_[1] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[2]),
        .Q(\rx_data_latched_reg_n_0_[2] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[3]),
        .Q(\rx_data_latched_reg_n_0_[3] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[4]),
        .Q(\rx_data_latched_reg_n_0_[4] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[5]),
        .Q(\rx_data_latched_reg_n_0_[5] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[6]),
        .Q(\rx_data_latched_reg_n_0_[6] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[7]),
        .Q(\rx_data_latched_reg_n_0_[7] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[8] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[8]),
        .Q(\rx_data_latched_reg_n_0_[8] ),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[9] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_data_latched[9]),
        .Q(\rx_data_latched_reg_n_0_[9] ),
        .R(spi_master_inst_n_0));
  LUT4 #(
    .INIT(16'hFB08)) 
    spi_en_i_1
       (.I0(s00_axi_wdata[1]),
        .I1(\clk_div[7]_i_2_n_0 ),
        .I2(spi_en_i_2_n_0),
        .I3(p_5_in),
        .O(spi_en_i_1_n_0));
  LUT4 #(
    .INIT(16'hFFBF)) 
    spi_en_i_2
       (.I0(p_0_in_0[2]),
        .I1(s00_axi_wstrb[0]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .O(spi_en_i_2_n_0));
  FDRE spi_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(spi_en_i_1_n_0),
        .Q(p_5_in),
        .R(p_0_in));
  design_1_spi_controller_0_0_spi_master spi_master_inst
       (.D(rx_data_latched),
        .E(slv_reg_rden),
        .\FSM_onehot_current_state_reg[1] (spi_master_inst_n_37),
        .Q(tx_data),
        .SR(spi_master_inst_n_0),
        .axi_araddr(axi_araddr),
        .\axi_rdata_reg[7] (clk_div),
        .\axi_rdata_reg[8] (\axi_rdata[15]_i_2_n_0 ),
        .capture_rx_next(capture_rx_next),
        .cs_n(cs_n),
        .done(done),
        .done_latched(done_latched),
        .miso(miso),
        .mosi(mosi),
        .p_5_in(p_5_in),
        .\rx_data_latched_reg[15] ({\rx_data_latched_reg_n_0_[15] ,\rx_data_latched_reg_n_0_[14] ,\rx_data_latched_reg_n_0_[13] ,\rx_data_latched_reg_n_0_[12] ,\rx_data_latched_reg_n_0_[11] ,\rx_data_latched_reg_n_0_[10] ,\rx_data_latched_reg_n_0_[9] ,\rx_data_latched_reg_n_0_[8] ,\rx_data_latched_reg_n_0_[7] ,\rx_data_latched_reg_n_0_[6] ,\rx_data_latched_reg_n_0_[5] ,\rx_data_latched_reg_n_0_[4] ,\rx_data_latched_reg_n_0_[3] ,\rx_data_latched_reg_n_0_[2] ,\rx_data_latched_reg_n_0_[1] ,\rx_data_latched_reg_n_0_[0] }),
        .\rx_data_reg[0] (sw_rst_reg_n_0),
        .\rx_data_reg[15] (reg_data_out[15:0]),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sclk(sclk),
        .start(start));
  LUT6 #(
    .INIT(64'h0000000000400000)) 
    start_i_1
       (.I0(p_0_in_0[2]),
        .I1(s00_axi_wstrb[0]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(s00_axi_wdata[0]),
        .I5(sw_rst_i_2_n_0),
        .O(start_i_1_n_0));
  FDRE start_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(start_i_1_n_0),
        .Q(start),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000000010000000)) 
    sw_rst_i_1
       (.I0(p_0_in_0[1]),
        .I1(p_0_in_0[2]),
        .I2(p_0_in_0[0]),
        .I3(s00_axi_wstrb[0]),
        .I4(s00_axi_wdata[0]),
        .I5(sw_rst_i_2_n_0),
        .O(sw_rst_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    sw_rst_i_2
       (.I0(s00_axi_aresetn),
        .I1(S_AXI_WREADY),
        .I2(S_AXI_AWREADY),
        .I3(s00_axi_wvalid),
        .I4(s00_axi_awvalid),
        .O(sw_rst_i_2_n_0));
  FDRE sw_rst_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(sw_rst_i_1_n_0),
        .Q(sw_rst_reg_n_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00000080)) 
    \tx_data[15]_i_1 
       (.I0(\clk_div[7]_i_2_n_0 ),
        .I1(p_0_in_0[2]),
        .I2(s00_axi_wstrb[1]),
        .I3(p_0_in_0[0]),
        .I4(p_0_in_0[1]),
        .O(p_1_in[15]));
  LUT5 #(
    .INIT(32'h00000080)) 
    \tx_data[7]_i_1 
       (.I0(\clk_div[7]_i_2_n_0 ),
        .I1(p_0_in_0[2]),
        .I2(s00_axi_wstrb[0]),
        .I3(p_0_in_0[0]),
        .I4(p_0_in_0[1]),
        .O(p_1_in[7]));
  FDRE \tx_data_reg[0] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[0]),
        .Q(tx_data[0]),
        .R(p_0_in));
  FDRE \tx_data_reg[10] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[10]),
        .Q(tx_data[10]),
        .R(p_0_in));
  FDRE \tx_data_reg[11] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[11]),
        .Q(tx_data[11]),
        .R(p_0_in));
  FDRE \tx_data_reg[12] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[12]),
        .Q(tx_data[12]),
        .R(p_0_in));
  FDRE \tx_data_reg[13] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[13]),
        .Q(tx_data[13]),
        .R(p_0_in));
  FDRE \tx_data_reg[14] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[14]),
        .Q(tx_data[14]),
        .R(p_0_in));
  FDRE \tx_data_reg[15] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[15]),
        .Q(tx_data[15]),
        .R(p_0_in));
  FDRE \tx_data_reg[1] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[1]),
        .Q(tx_data[1]),
        .R(p_0_in));
  FDRE \tx_data_reg[2] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[2]),
        .Q(tx_data[2]),
        .R(p_0_in));
  FDRE \tx_data_reg[3] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[3]),
        .Q(tx_data[3]),
        .R(p_0_in));
  FDRE \tx_data_reg[4] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[4]),
        .Q(tx_data[4]),
        .R(p_0_in));
  FDRE \tx_data_reg[5] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[5]),
        .Q(tx_data[5]),
        .R(p_0_in));
  FDRE \tx_data_reg[6] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[6]),
        .Q(tx_data[6]),
        .R(p_0_in));
  FDRE \tx_data_reg[7] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[7]),
        .Q(tx_data[7]),
        .R(p_0_in));
  FDRE \tx_data_reg[8] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[8]),
        .Q(tx_data[8]),
        .R(p_0_in));
  FDRE \tx_data_reg[9] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[9]),
        .Q(tx_data[9]),
        .R(p_0_in));
endmodule

(* ORIG_REF_NAME = "spi_cs_ctrl" *) 
module design_1_spi_controller_0_0_spi_cs_ctrl
   (cs_n,
    cs_n_reg_0,
    s00_axi_aclk);
  output cs_n;
  input cs_n_reg_0;
  input s00_axi_aclk;

  wire cs_n;
  wire cs_n_reg_0;
  wire s00_axi_aclk;

  FDRE cs_n_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(cs_n_reg_0),
        .Q(cs_n),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "spi_fsm" *) 
module design_1_spi_controller_0_0_spi_fsm
   (assert_cs,
    E,
    sclk,
    load_reg_0,
    \axi_araddr_reg[4] ,
    clk_div_en,
    \FSM_onehot_current_state_reg[1]_0 ,
    s00_axi_aresetn_0,
    D,
    \FSM_onehot_current_state_reg[1]_1 ,
    SR,
    s00_axi_aclk,
    \cnt_reg[4]_0 ,
    fall_en,
    axi_araddr,
    \axi_rdata_reg[0] ,
    \cnt_reg[0]_0 ,
    s00_axi_aresetn,
    sclk_reg_0,
    cs_n,
    p_5_in,
    start,
    Q,
    \tx_sr_reg[15] ,
    done_latched_reg,
    done_latched);
  output assert_cs;
  output [0:0]E;
  output sclk;
  output [0:0]load_reg_0;
  output [0:0]\axi_araddr_reg[4] ;
  output clk_div_en;
  output \FSM_onehot_current_state_reg[1]_0 ;
  output s00_axi_aresetn_0;
  output [15:0]D;
  output \FSM_onehot_current_state_reg[1]_1 ;
  input [0:0]SR;
  input s00_axi_aclk;
  input [0:0]\cnt_reg[4]_0 ;
  input fall_en;
  input [2:0]axi_araddr;
  input \axi_rdata_reg[0] ;
  input \cnt_reg[0]_0 ;
  input s00_axi_aresetn;
  input [0:0]sclk_reg_0;
  input cs_n;
  input [0:0]p_5_in;
  input start;
  input [15:0]Q;
  input [14:0]\tx_sr_reg[15] ;
  input [0:0]done_latched_reg;
  input done_latched;

  wire [15:0]D;
  wire [0:0]E;
  wire \FSM_onehot_current_state[0]_i_1_n_0 ;
  wire \FSM_onehot_current_state[1]_i_1_n_0 ;
  wire \FSM_onehot_current_state[2]_i_1_n_0 ;
  wire \FSM_onehot_current_state_reg[1]_0 ;
  wire \FSM_onehot_current_state_reg[1]_1 ;
  wire [15:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire [2:0]axi_araddr;
  wire [0:0]\axi_araddr_reg[4] ;
  wire \axi_rdata_reg[0] ;
  wire clk_div_en;
  wire cnt;
  wire \cnt[4]_i_1__0_n_0 ;
  wire [4:0]cnt_reg;
  wire \cnt_reg[0]_0 ;
  wire [0:0]\cnt_reg[4]_0 ;
  wire cs_n;
  wire done_latched;
  wire [0:0]done_latched_reg;
  wire fall_en;
  wire latch_rx0;
  wire load0;
  wire [0:0]load_reg_0;
  wire [4:0]p_0_in__1;
  wire [0:0]p_5_in;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire s00_axi_aresetn_0;
  wire sclk;
  wire sclk_i_1_n_0;
  wire [0:0]sclk_reg_0;
  wire start;
  wire [14:0]\tx_sr_reg[15] ;

  LUT5 #(
    .INIT(32'hFFFF0444)) 
    \FSM_onehot_current_state[0]_i_1 
       (.I0(latch_rx0),
        .I1(cnt),
        .I2(p_5_in),
        .I3(start),
        .I4(\FSM_onehot_current_state_reg[1]_0 ),
        .O(\FSM_onehot_current_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAA8888888)) 
    \FSM_onehot_current_state[1]_i_1 
       (.I0(clk_div_en),
        .I1(latch_rx0),
        .I2(cnt),
        .I3(p_5_in),
        .I4(start),
        .I5(\FSM_onehot_current_state_reg[1]_0 ),
        .O(\FSM_onehot_current_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCCCCDDDDCCCCC888)) 
    \FSM_onehot_current_state[2]_i_1 
       (.I0(latch_rx0),
        .I1(cnt),
        .I2(p_5_in),
        .I3(start),
        .I4(\FSM_onehot_current_state_reg[1]_0 ),
        .I5(clk_div_en),
        .O(\FSM_onehot_current_state[2]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:100,DONE:010," *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_current_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_current_state[0]_i_1_n_0 ),
        .Q(cnt),
        .S(SR));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:100,DONE:010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_current_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg[1]_0 ),
        .R(SR));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:100,DONE:010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_current_state[2]_i_1_n_0 ),
        .Q(clk_div_en),
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFFFFFF40404000)) 
    \axi_rdata[0]_i_1 
       (.I0(axi_araddr[2]),
        .I1(axi_araddr[1]),
        .I2(axi_araddr[0]),
        .I3(clk_div_en),
        .I4(\FSM_onehot_current_state_reg[1]_0 ),
        .I5(\axi_rdata_reg[0] ),
        .O(\axi_araddr_reg[4] ));
  LUT1 #(
    .INIT(2'h1)) 
    \cnt[0]_i_1__0 
       (.I0(cnt_reg[0]),
        .O(p_0_in__1[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \cnt[1]_i_1__0 
       (.I0(cnt_reg[0]),
        .I1(cnt_reg[1]),
        .O(p_0_in__1[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \cnt[2]_i_1 
       (.I0(cnt_reg[0]),
        .I1(cnt_reg[1]),
        .I2(cnt_reg[2]),
        .O(p_0_in__1[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \cnt[3]_i_1 
       (.I0(cnt_reg[3]),
        .I1(cnt_reg[0]),
        .I2(cnt_reg[1]),
        .I3(cnt_reg[2]),
        .O(p_0_in__1[3]));
  LUT3 #(
    .INIT(8'hFB)) 
    \cnt[4]_i_1__0 
       (.I0(cnt),
        .I1(s00_axi_aresetn),
        .I2(\cnt_reg[0]_0 ),
        .O(\cnt[4]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \cnt[4]_i_3 
       (.I0(cnt_reg[4]),
        .I1(cnt_reg[2]),
        .I2(cnt_reg[1]),
        .I3(cnt_reg[0]),
        .I4(cnt_reg[3]),
        .O(p_0_in__1[4]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\cnt_reg[4]_0 ),
        .D(p_0_in__1[0]),
        .Q(cnt_reg[0]),
        .R(\cnt[4]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\cnt_reg[4]_0 ),
        .D(p_0_in__1[1]),
        .Q(cnt_reg[1]),
        .R(\cnt[4]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\cnt_reg[4]_0 ),
        .D(p_0_in__1[2]),
        .Q(cnt_reg[2]),
        .R(\cnt[4]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\cnt_reg[4]_0 ),
        .D(p_0_in__1[3]),
        .Q(cnt_reg[3]),
        .R(\cnt[4]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\cnt_reg[4]_0 ),
        .D(p_0_in__1[4]),
        .Q(cnt_reg[4]),
        .R(\cnt[4]_i_1__0_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFDDFD)) 
    cs_n_i_1
       (.I0(s00_axi_aresetn),
        .I1(\cnt_reg[0]_0 ),
        .I2(cs_n),
        .I3(assert_cs),
        .I4(\FSM_onehot_current_state_reg[1]_0 ),
        .O(s00_axi_aresetn_0));
  LUT6 #(
    .INIT(64'hEFFFFFFFAAAAAAAA)) 
    done_latched_i_1
       (.I0(\FSM_onehot_current_state_reg[1]_0 ),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[1]),
        .I3(axi_araddr[0]),
        .I4(done_latched_reg),
        .I5(done_latched),
        .O(\FSM_onehot_current_state_reg[1]_1 ));
  LUT6 #(
    .INIT(64'h0000000080000000)) 
    latch_rx_i_1
       (.I0(\cnt_reg[4]_0 ),
        .I1(cnt_reg[3]),
        .I2(cnt_reg[0]),
        .I3(cnt_reg[1]),
        .I4(cnt_reg[2]),
        .I5(cnt_reg[4]),
        .O(latch_rx0));
  FDRE latch_rx_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(latch_rx0),
        .Q(E),
        .R(SR));
  LUT3 #(
    .INIT(8'h80)) 
    load_i_1
       (.I0(cnt),
        .I1(p_5_in),
        .I2(start),
        .O(load0));
  FDRE load_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(load0),
        .Q(assert_cs),
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFFFFFFDFDFFFDF)) 
    sclk_i_1
       (.I0(clk_div_en),
        .I1(\cnt_reg[0]_0 ),
        .I2(s00_axi_aresetn),
        .I3(sclk),
        .I4(fall_en),
        .I5(sclk_reg_0),
        .O(sclk_i_1_n_0));
  FDRE sclk_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(sclk_i_1_n_0),
        .Q(sclk),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    \tx_sr[0]_i_1 
       (.I0(assert_cs),
        .I1(Q[0]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[10]_i_1 
       (.I0(Q[10]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [9]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[11]_i_1 
       (.I0(Q[11]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [10]),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[12]_i_1 
       (.I0(Q[12]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [11]),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[13]_i_1 
       (.I0(Q[13]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [12]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[14]_i_1 
       (.I0(Q[14]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [13]),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \tx_sr[15]_i_1 
       (.I0(assert_cs),
        .I1(fall_en),
        .O(load_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[15]_i_2 
       (.I0(Q[15]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [14]),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[1]_i_1 
       (.I0(Q[1]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [0]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[2]_i_1 
       (.I0(Q[2]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [1]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[3]_i_1 
       (.I0(Q[3]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [2]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[4]_i_1 
       (.I0(Q[4]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [3]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[5]_i_1 
       (.I0(Q[5]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [4]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[6]_i_1 
       (.I0(Q[6]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [5]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[7]_i_1 
       (.I0(Q[7]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [6]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[8]_i_1 
       (.I0(Q[8]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [7]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[9]_i_1 
       (.I0(Q[9]),
        .I1(assert_cs),
        .I2(\tx_sr_reg[15] [8]),
        .O(D[9]));
endmodule

(* ORIG_REF_NAME = "spi_master" *) 
module design_1_spi_controller_0_0_spi_master
   (SR,
    sclk,
    cs_n,
    mosi,
    D,
    \rx_data_reg[15] ,
    done,
    \FSM_onehot_current_state_reg[1] ,
    s00_axi_aclk,
    Q,
    axi_araddr,
    \axi_rdata_reg[7] ,
    \rx_data_reg[0] ,
    s00_axi_aresetn,
    p_5_in,
    start,
    capture_rx_next,
    \rx_data_latched_reg[15] ,
    \axi_rdata_reg[8] ,
    done_latched,
    E,
    miso);
  output [0:0]SR;
  output sclk;
  output cs_n;
  output mosi;
  output [15:0]D;
  output [15:0]\rx_data_reg[15] ;
  output done;
  output \FSM_onehot_current_state_reg[1] ;
  input s00_axi_aclk;
  input [15:0]Q;
  input [2:0]axi_araddr;
  input [7:0]\axi_rdata_reg[7] ;
  input \rx_data_reg[0] ;
  input s00_axi_aresetn;
  input [0:0]p_5_in;
  input start;
  input capture_rx_next;
  input [15:0]\rx_data_latched_reg[15] ;
  input \axi_rdata_reg[8] ;
  input done_latched;
  input [0:0]E;
  input miso;

  wire [15:0]D;
  wire [0:0]E;
  wire \FSM_onehot_current_state_reg[1] ;
  wire [15:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire [2:0]axi_araddr;
  wire [7:0]\axi_rdata_reg[7] ;
  wire \axi_rdata_reg[8] ;
  wire capture_rx_next;
  wire clk_div_en;
  wire cnt0;
  wire cs_n;
  wire done;
  wire done_latched;
  wire fall_en;
  wire latch_rx;
  wire miso;
  wire mosi;
  wire [0:0]p_5_in;
  wire rise_en;
  wire [15:0]\rx_data_latched_reg[15] ;
  wire \rx_data_reg[0] ;
  wire [15:0]\rx_data_reg[15] ;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire sclk;
  wire spi_fsm_1_n_10;
  wire spi_fsm_1_n_11;
  wire spi_fsm_1_n_12;
  wire spi_fsm_1_n_13;
  wire spi_fsm_1_n_14;
  wire spi_fsm_1_n_15;
  wire spi_fsm_1_n_16;
  wire spi_fsm_1_n_17;
  wire spi_fsm_1_n_18;
  wire spi_fsm_1_n_19;
  wire spi_fsm_1_n_20;
  wire spi_fsm_1_n_21;
  wire spi_fsm_1_n_22;
  wire spi_fsm_1_n_23;
  wire spi_fsm_1_n_3;
  wire spi_fsm_1_n_7;
  wire spi_fsm_1_n_8;
  wire spi_fsm_1_n_9;
  wire spi_shift_reg_1_n_2;
  wire spi_shift_reg_1_n_34;
  wire spi_shift_reg_1_n_35;
  wire spi_shift_reg_1_n_36;
  wire spi_shift_reg_1_n_37;
  wire spi_shift_reg_1_n_38;
  wire spi_shift_reg_1_n_39;
  wire spi_shift_reg_1_n_40;
  wire spi_shift_reg_1_n_41;
  wire spi_shift_reg_1_n_42;
  wire spi_shift_reg_1_n_43;
  wire spi_shift_reg_1_n_44;
  wire spi_shift_reg_1_n_45;
  wire spi_shift_reg_1_n_46;
  wire spi_shift_reg_1_n_47;
  wire spi_shift_reg_1_n_48;
  wire start;

  design_1_spi_controller_0_0_spi_clk_div spi_clk_div_1
       (.E(rise_en),
        .clk_div_en(clk_div_en),
        .fall_en(fall_en),
        .fall_en1_carry_0(\axi_rdata_reg[7] ),
        .rise_en_reg_0(cnt0),
        .rise_en_reg_1(\rx_data_reg[0] ),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn));
  design_1_spi_controller_0_0_spi_cs_ctrl spi_cs_ctrl_1
       (.cs_n(cs_n),
        .cs_n_reg_0(spi_fsm_1_n_7),
        .s00_axi_aclk(s00_axi_aclk));
  design_1_spi_controller_0_0_spi_fsm spi_fsm_1
       (.D({spi_fsm_1_n_8,spi_fsm_1_n_9,spi_fsm_1_n_10,spi_fsm_1_n_11,spi_fsm_1_n_12,spi_fsm_1_n_13,spi_fsm_1_n_14,spi_fsm_1_n_15,spi_fsm_1_n_16,spi_fsm_1_n_17,spi_fsm_1_n_18,spi_fsm_1_n_19,spi_fsm_1_n_20,spi_fsm_1_n_21,spi_fsm_1_n_22,spi_fsm_1_n_23}),
        .E(latch_rx),
        .\FSM_onehot_current_state_reg[1]_0 (done),
        .\FSM_onehot_current_state_reg[1]_1 (\FSM_onehot_current_state_reg[1] ),
        .Q(Q),
        .SR(SR),
        .assert_cs(assert_cs),
        .axi_araddr(axi_araddr),
        .\axi_araddr_reg[4] (\rx_data_reg[15] [0]),
        .\axi_rdata_reg[0] (spi_shift_reg_1_n_2),
        .clk_div_en(clk_div_en),
        .\cnt_reg[0]_0 (\rx_data_reg[0] ),
        .\cnt_reg[4]_0 (cnt0),
        .cs_n(cs_n),
        .done_latched(done_latched),
        .done_latched_reg(E),
        .fall_en(fall_en),
        .load_reg_0(spi_fsm_1_n_3),
        .p_5_in(p_5_in),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_aresetn_0(spi_fsm_1_n_7),
        .sclk(sclk),
        .sclk_reg_0(rise_en),
        .start(start),
        .\tx_sr_reg[15] ({spi_shift_reg_1_n_34,spi_shift_reg_1_n_35,spi_shift_reg_1_n_36,spi_shift_reg_1_n_37,spi_shift_reg_1_n_38,spi_shift_reg_1_n_39,spi_shift_reg_1_n_40,spi_shift_reg_1_n_41,spi_shift_reg_1_n_42,spi_shift_reg_1_n_43,spi_shift_reg_1_n_44,spi_shift_reg_1_n_45,spi_shift_reg_1_n_46,spi_shift_reg_1_n_47,spi_shift_reg_1_n_48}));
  design_1_spi_controller_0_0_spi_shift_reg spi_shift_reg_1
       (.D(D),
        .E(spi_fsm_1_n_3),
        .Q(Q),
        .SR(SR),
        .assert_cs(assert_cs),
        .axi_araddr(axi_araddr),
        .\axi_rdata_reg[7] (\axi_rdata_reg[7] ),
        .\axi_rdata_reg[8] (\axi_rdata_reg[8] ),
        .capture_rx_next(capture_rx_next),
        .done_latched(done_latched),
        .fall_en(fall_en),
        .miso(miso),
        .mosi(mosi),
        .p_5_in(p_5_in),
        .\rx_data_latched_reg[15] (\rx_data_latched_reg[15] ),
        .\rx_data_reg[0]_0 (\rx_data_reg[0] ),
        .\rx_data_reg[15]_0 (\rx_data_reg[15] [15:1]),
        .\rx_data_reg[15]_1 (latch_rx),
        .\rx_sr_reg[15]_0 (rise_en),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .\tx_data_reg[0] (spi_shift_reg_1_n_2),
        .\tx_sr_reg[14]_0 ({spi_shift_reg_1_n_34,spi_shift_reg_1_n_35,spi_shift_reg_1_n_36,spi_shift_reg_1_n_37,spi_shift_reg_1_n_38,spi_shift_reg_1_n_39,spi_shift_reg_1_n_40,spi_shift_reg_1_n_41,spi_shift_reg_1_n_42,spi_shift_reg_1_n_43,spi_shift_reg_1_n_44,spi_shift_reg_1_n_45,spi_shift_reg_1_n_46,spi_shift_reg_1_n_47,spi_shift_reg_1_n_48}),
        .\tx_sr_reg[15]_0 ({spi_fsm_1_n_8,spi_fsm_1_n_9,spi_fsm_1_n_10,spi_fsm_1_n_11,spi_fsm_1_n_12,spi_fsm_1_n_13,spi_fsm_1_n_14,spi_fsm_1_n_15,spi_fsm_1_n_16,spi_fsm_1_n_17,spi_fsm_1_n_18,spi_fsm_1_n_19,spi_fsm_1_n_20,spi_fsm_1_n_21,spi_fsm_1_n_22,spi_fsm_1_n_23}));
endmodule

(* ORIG_REF_NAME = "spi_shift_reg" *) 
module design_1_spi_controller_0_0_spi_shift_reg
   (mosi,
    SR,
    \tx_data_reg[0] ,
    D,
    \rx_data_reg[15]_0 ,
    \tx_sr_reg[14]_0 ,
    s00_axi_aclk,
    Q,
    axi_araddr,
    \axi_rdata_reg[7] ,
    \rx_data_reg[0]_0 ,
    s00_axi_aresetn,
    capture_rx_next,
    \rx_data_latched_reg[15] ,
    \axi_rdata_reg[8] ,
    done_latched,
    p_5_in,
    fall_en,
    assert_cs,
    E,
    \tx_sr_reg[15]_0 ,
    \rx_sr_reg[15]_0 ,
    miso,
    \rx_data_reg[15]_1 );
  output mosi;
  output [0:0]SR;
  output \tx_data_reg[0] ;
  output [15:0]D;
  output [14:0]\rx_data_reg[15]_0 ;
  output [14:0]\tx_sr_reg[14]_0 ;
  input s00_axi_aclk;
  input [15:0]Q;
  input [2:0]axi_araddr;
  input [7:0]\axi_rdata_reg[7] ;
  input \rx_data_reg[0]_0 ;
  input s00_axi_aresetn;
  input capture_rx_next;
  input [15:0]\rx_data_latched_reg[15] ;
  input \axi_rdata_reg[8] ;
  input done_latched;
  input [0:0]p_5_in;
  input fall_en;
  input assert_cs;
  input [0:0]E;
  input [15:0]\tx_sr_reg[15]_0 ;
  input [0:0]\rx_sr_reg[15]_0 ;
  input miso;
  input [0:0]\rx_data_reg[15]_1 ;

  wire [15:0]D;
  wire [0:0]E;
  wire [15:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire [2:0]axi_araddr;
  wire \axi_rdata[1]_i_2_n_0 ;
  wire [7:0]\axi_rdata_reg[7] ;
  wire \axi_rdata_reg[8] ;
  wire capture_rx_next;
  wire done_latched;
  wire fall_en;
  wire miso;
  wire mosi;
  wire mosi_i_2_n_0;
  wire p_2_in;
  wire [0:0]p_5_in;
  wire [15:0]rx_data;
  wire [15:0]\rx_data_latched_reg[15] ;
  wire \rx_data_reg[0]_0 ;
  wire [14:0]\rx_data_reg[15]_0 ;
  wire [0:0]\rx_data_reg[15]_1 ;
  wire [15:0]rx_sr;
  wire [0:0]\rx_sr_reg[15]_0 ;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire \tx_data_reg[0] ;
  wire [14:0]\tx_sr_reg[14]_0 ;
  wire [15:0]\tx_sr_reg[15]_0 ;

  LUT6 #(
    .INIT(64'h33E200E200000000)) 
    \axi_rdata[0]_i_2 
       (.I0(Q[0]),
        .I1(axi_araddr[0]),
        .I2(D[0]),
        .I3(axi_araddr[1]),
        .I4(\axi_rdata_reg[7] [0]),
        .I5(axi_araddr[2]),
        .O(\tx_data_reg[0] ));
  LUT6 #(
    .INIT(64'h00000000B8FFB800)) 
    \axi_rdata[10]_i_1 
       (.I0(rx_data[10]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [10]),
        .I3(axi_araddr[0]),
        .I4(Q[10]),
        .I5(\axi_rdata_reg[8] ),
        .O(\rx_data_reg[15]_0 [9]));
  LUT6 #(
    .INIT(64'h00000000B8FFB800)) 
    \axi_rdata[11]_i_1 
       (.I0(rx_data[11]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [11]),
        .I3(axi_araddr[0]),
        .I4(Q[11]),
        .I5(\axi_rdata_reg[8] ),
        .O(\rx_data_reg[15]_0 [10]));
  LUT6 #(
    .INIT(64'h00000000B8FFB800)) 
    \axi_rdata[12]_i_1 
       (.I0(rx_data[12]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [12]),
        .I3(axi_araddr[0]),
        .I4(Q[12]),
        .I5(\axi_rdata_reg[8] ),
        .O(\rx_data_reg[15]_0 [11]));
  LUT6 #(
    .INIT(64'h00000000B8FFB800)) 
    \axi_rdata[13]_i_1 
       (.I0(rx_data[13]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [13]),
        .I3(axi_araddr[0]),
        .I4(Q[13]),
        .I5(\axi_rdata_reg[8] ),
        .O(\rx_data_reg[15]_0 [12]));
  LUT6 #(
    .INIT(64'h00000000B8FFB800)) 
    \axi_rdata[14]_i_1 
       (.I0(rx_data[14]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [14]),
        .I3(axi_araddr[0]),
        .I4(Q[14]),
        .I5(\axi_rdata_reg[8] ),
        .O(\rx_data_reg[15]_0 [13]));
  LUT6 #(
    .INIT(64'h00000000B8FFB800)) 
    \axi_rdata[15]_i_1 
       (.I0(rx_data[15]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [15]),
        .I3(axi_araddr[0]),
        .I4(Q[15]),
        .I5(\axi_rdata_reg[8] ),
        .O(\rx_data_reg[15]_0 [14]));
  LUT6 #(
    .INIT(64'hB8B88888BB88BBBB)) 
    \axi_rdata[1]_i_1 
       (.I0(\axi_rdata[1]_i_2_n_0 ),
        .I1(axi_araddr[2]),
        .I2(done_latched),
        .I3(p_5_in),
        .I4(axi_araddr[1]),
        .I5(axi_araddr[0]),
        .O(\rx_data_reg[15]_0 [0]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[1]_i_2 
       (.I0(\axi_rdata_reg[7] [1]),
        .I1(axi_araddr[1]),
        .I2(D[1]),
        .I3(axi_araddr[0]),
        .I4(Q[1]),
        .O(\axi_rdata[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0A008F8F0A008585)) 
    \axi_rdata[2]_i_1 
       (.I0(axi_araddr[2]),
        .I1(\axi_rdata_reg[7] [2]),
        .I2(axi_araddr[1]),
        .I3(D[2]),
        .I4(axi_araddr[0]),
        .I5(Q[2]),
        .O(\rx_data_reg[15]_0 [1]));
  LUT6 #(
    .INIT(64'h00F0A0C00000A0C0)) 
    \axi_rdata[3]_i_1 
       (.I0(\axi_rdata_reg[7] [3]),
        .I1(Q[3]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[1]),
        .I4(axi_araddr[0]),
        .I5(D[3]),
        .O(\rx_data_reg[15]_0 [2]));
  LUT6 #(
    .INIT(64'h00F0A0C00000A0C0)) 
    \axi_rdata[4]_i_1 
       (.I0(\axi_rdata_reg[7] [4]),
        .I1(Q[4]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[1]),
        .I4(axi_araddr[0]),
        .I5(D[4]),
        .O(\rx_data_reg[15]_0 [3]));
  LUT6 #(
    .INIT(64'h00F0A0C00000A0C0)) 
    \axi_rdata[5]_i_1 
       (.I0(\axi_rdata_reg[7] [5]),
        .I1(Q[5]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[1]),
        .I4(axi_araddr[0]),
        .I5(D[5]),
        .O(\rx_data_reg[15]_0 [4]));
  LUT6 #(
    .INIT(64'h00F0A0C00000A0C0)) 
    \axi_rdata[6]_i_1 
       (.I0(\axi_rdata_reg[7] [6]),
        .I1(Q[6]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[1]),
        .I4(axi_araddr[0]),
        .I5(D[6]),
        .O(\rx_data_reg[15]_0 [5]));
  LUT6 #(
    .INIT(64'h00F0A0C00000A0C0)) 
    \axi_rdata[7]_i_1 
       (.I0(\axi_rdata_reg[7] [7]),
        .I1(Q[7]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[1]),
        .I4(axi_araddr[0]),
        .I5(D[7]),
        .O(\rx_data_reg[15]_0 [6]));
  LUT6 #(
    .INIT(64'h00000000B8FFB800)) 
    \axi_rdata[8]_i_1 
       (.I0(rx_data[8]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [8]),
        .I3(axi_araddr[0]),
        .I4(Q[8]),
        .I5(\axi_rdata_reg[8] ),
        .O(\rx_data_reg[15]_0 [7]));
  LUT6 #(
    .INIT(64'h00000000B8FFB800)) 
    \axi_rdata[9]_i_1 
       (.I0(rx_data[9]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [9]),
        .I3(axi_araddr[0]),
        .I4(Q[9]),
        .I5(\axi_rdata_reg[8] ),
        .O(\rx_data_reg[15]_0 [8]));
  LUT2 #(
    .INIT(4'hB)) 
    mosi_i_1
       (.I0(\rx_data_reg[0]_0 ),
        .I1(s00_axi_aresetn),
        .O(SR));
  LUT4 #(
    .INIT(16'hFB08)) 
    mosi_i_2
       (.I0(p_2_in),
        .I1(fall_en),
        .I2(assert_cs),
        .I3(mosi),
        .O(mosi_i_2_n_0));
  FDRE mosi_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(mosi_i_2_n_0),
        .Q(mosi),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[0]_i_1 
       (.I0(rx_data[0]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [0]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[10]_i_1 
       (.I0(rx_data[10]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [10]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[11]_i_1 
       (.I0(rx_data[11]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [11]),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[12]_i_1 
       (.I0(rx_data[12]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [12]),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[13]_i_1 
       (.I0(rx_data[13]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [13]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[14]_i_1 
       (.I0(rx_data[14]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [14]),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[15]_i_1 
       (.I0(rx_data[15]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [15]),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[1]_i_1 
       (.I0(rx_data[1]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [1]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[2]_i_1 
       (.I0(rx_data[2]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [2]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[3]_i_1 
       (.I0(rx_data[3]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [3]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[4]_i_1 
       (.I0(rx_data[4]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [4]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[5]_i_1 
       (.I0(rx_data[5]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [5]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[6]_i_1 
       (.I0(rx_data[6]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [6]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[7]_i_1 
       (.I0(rx_data[7]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [7]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[8]_i_1 
       (.I0(rx_data[8]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [8]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_data_latched[9]_i_1 
       (.I0(rx_data[9]),
        .I1(capture_rx_next),
        .I2(\rx_data_latched_reg[15] [9]),
        .O(D[9]));
  FDRE \rx_data_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[0]),
        .Q(rx_data[0]),
        .R(SR));
  FDRE \rx_data_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[10]),
        .Q(rx_data[10]),
        .R(SR));
  FDRE \rx_data_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[11]),
        .Q(rx_data[11]),
        .R(SR));
  FDRE \rx_data_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[12]),
        .Q(rx_data[12]),
        .R(SR));
  FDRE \rx_data_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[13]),
        .Q(rx_data[13]),
        .R(SR));
  FDRE \rx_data_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[14]),
        .Q(rx_data[14]),
        .R(SR));
  FDRE \rx_data_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[15]),
        .Q(rx_data[15]),
        .R(SR));
  FDRE \rx_data_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[1]),
        .Q(rx_data[1]),
        .R(SR));
  FDRE \rx_data_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[2]),
        .Q(rx_data[2]),
        .R(SR));
  FDRE \rx_data_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[3]),
        .Q(rx_data[3]),
        .R(SR));
  FDRE \rx_data_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[4]),
        .Q(rx_data[4]),
        .R(SR));
  FDRE \rx_data_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[5]),
        .Q(rx_data[5]),
        .R(SR));
  FDRE \rx_data_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[6]),
        .Q(rx_data[6]),
        .R(SR));
  FDRE \rx_data_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[7]),
        .Q(rx_data[7]),
        .R(SR));
  FDRE \rx_data_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[8]),
        .Q(rx_data[8]),
        .R(SR));
  FDRE \rx_data_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_sr[9]),
        .Q(rx_data[9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(miso),
        .Q(rx_sr[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[9]),
        .Q(rx_sr[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[10]),
        .Q(rx_sr[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[11]),
        .Q(rx_sr[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[12]),
        .Q(rx_sr[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[13]),
        .Q(rx_sr[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[14]),
        .Q(rx_sr[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[0]),
        .Q(rx_sr[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[1]),
        .Q(rx_sr[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[2]),
        .Q(rx_sr[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[3]),
        .Q(rx_sr[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[4]),
        .Q(rx_sr[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[5]),
        .Q(rx_sr[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[6]),
        .Q(rx_sr[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[7]),
        .Q(rx_sr[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[8]),
        .Q(rx_sr[9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [0]),
        .Q(\tx_sr_reg[14]_0 [0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[10] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [10]),
        .Q(\tx_sr_reg[14]_0 [10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[11] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [11]),
        .Q(\tx_sr_reg[14]_0 [11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[12] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [12]),
        .Q(\tx_sr_reg[14]_0 [12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[13] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [13]),
        .Q(\tx_sr_reg[14]_0 [13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[14] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [14]),
        .Q(\tx_sr_reg[14]_0 [14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[15] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [15]),
        .Q(p_2_in),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [1]),
        .Q(\tx_sr_reg[14]_0 [1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [2]),
        .Q(\tx_sr_reg[14]_0 [2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [3]),
        .Q(\tx_sr_reg[14]_0 [3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [4]),
        .Q(\tx_sr_reg[14]_0 [4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [5]),
        .Q(\tx_sr_reg[14]_0 [5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[6] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [6]),
        .Q(\tx_sr_reg[14]_0 [6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[7] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [7]),
        .Q(\tx_sr_reg[14]_0 [7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[8] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [8]),
        .Q(\tx_sr_reg[14]_0 [8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[9] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\tx_sr_reg[15]_0 [9]),
        .Q(\tx_sr_reg[14]_0 [9]),
        .R(SR));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
