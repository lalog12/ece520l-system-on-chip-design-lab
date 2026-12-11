-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Sun Dec  6 16:18:00 2026
-- Host        : TABLET-9UARK71U running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/eduar/Documents/GitHub/school/ece520l/spi_ctrl_soc_eg/spi_ctrl_soc_eg/spi_ctrl_soc_eg.gen/sources_1/bd/design_1/ip/design_1_spi_controller_0_0/design_1_spi_controller_0_0_sim_netlist.vhdl
-- Design      : design_1_spi_controller_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_clk_div is
  port (
    fall_en : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    rise_en_reg_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    clk_div_en : in STD_LOGIC;
    fall_en1_carry_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    rise_en_reg_1 : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_clk_div : entity is "spi_clk_div";
end design_1_spi_controller_0_0_spi_clk_div;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_clk_div is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \cnt[7]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[7]_i_3_n_0\ : STD_LOGIC;
  signal cnt_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal fall_en1 : STD_LOGIC;
  signal fall_en1_carry_i_1_n_0 : STD_LOGIC;
  signal fall_en1_carry_i_2_n_0 : STD_LOGIC;
  signal fall_en1_carry_i_3_n_0 : STD_LOGIC;
  signal fall_en1_carry_i_4_n_0 : STD_LOGIC;
  signal fall_en1_carry_i_5_n_0 : STD_LOGIC;
  signal fall_en1_carry_i_6_n_0 : STD_LOGIC;
  signal fall_en1_carry_i_7_n_0 : STD_LOGIC;
  signal fall_en1_carry_i_8_n_0 : STD_LOGIC;
  signal fall_en1_carry_n_1 : STD_LOGIC;
  signal fall_en1_carry_n_2 : STD_LOGIC;
  signal fall_en1_carry_n_3 : STD_LOGIC;
  signal fall_en_i_1_n_0 : STD_LOGIC;
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal phase_i_1_n_0 : STD_LOGIC;
  signal phase_reg_n_0 : STD_LOGIC;
  signal rise_en_i_1_n_0 : STD_LOGIC;
  signal NLW_fall_en1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cnt[0]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \cnt[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \cnt[2]_i_1__0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \cnt[3]_i_1__0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \cnt[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \cnt[7]_i_3\ : label is "soft_lutpair2";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of fall_en1_carry : label is 11;
  attribute SOFT_HLUTNM of fall_en_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of rise_en_i_1 : label is "soft_lutpair1";
begin
  E(0) <= \^e\(0);
\cnt[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cnt_reg(0),
      O => \p_0_in__0\(0)
    );
\cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => cnt_reg(0),
      I1 => cnt_reg(1),
      O => \p_0_in__0\(1)
    );
\cnt[2]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => cnt_reg(0),
      I1 => cnt_reg(1),
      I2 => cnt_reg(2),
      O => \p_0_in__0\(2)
    );
\cnt[3]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => cnt_reg(3),
      I1 => cnt_reg(0),
      I2 => cnt_reg(1),
      I3 => cnt_reg(2),
      O => \p_0_in__0\(3)
    );
\cnt[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => cnt_reg(4),
      I1 => cnt_reg(2),
      I2 => cnt_reg(1),
      I3 => cnt_reg(0),
      I4 => cnt_reg(3),
      O => \p_0_in__0\(4)
    );
\cnt[4]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^e\(0),
      I1 => clk_div_en,
      O => rise_en_reg_0(0)
    );
\cnt[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => cnt_reg(5),
      I1 => cnt_reg(3),
      I2 => cnt_reg(0),
      I3 => cnt_reg(1),
      I4 => cnt_reg(2),
      I5 => cnt_reg(4),
      O => \p_0_in__0\(5)
    );
\cnt[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => cnt_reg(6),
      I1 => cnt_reg(4),
      I2 => \cnt[7]_i_3_n_0\,
      I3 => cnt_reg(3),
      I4 => cnt_reg(5),
      O => \p_0_in__0\(6)
    );
\cnt[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FBFF"
    )
        port map (
      I0 => fall_en1,
      I1 => clk_div_en,
      I2 => rise_en_reg_1,
      I3 => s00_axi_aresetn,
      O => \cnt[7]_i_1_n_0\
    );
\cnt[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => cnt_reg(7),
      I1 => cnt_reg(5),
      I2 => cnt_reg(3),
      I3 => \cnt[7]_i_3_n_0\,
      I4 => cnt_reg(4),
      I5 => cnt_reg(6),
      O => \p_0_in__0\(7)
    );
\cnt[7]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => cnt_reg(2),
      I1 => cnt_reg(1),
      I2 => cnt_reg(0),
      O => \cnt[7]_i_3_n_0\
    );
\cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \p_0_in__0\(0),
      Q => cnt_reg(0),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \p_0_in__0\(1),
      Q => cnt_reg(1),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \p_0_in__0\(2),
      Q => cnt_reg(2),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \p_0_in__0\(3),
      Q => cnt_reg(3),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \p_0_in__0\(4),
      Q => cnt_reg(4),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \p_0_in__0\(5),
      Q => cnt_reg(5),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \p_0_in__0\(6),
      Q => cnt_reg(6),
      R => \cnt[7]_i_1_n_0\
    );
\cnt_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \p_0_in__0\(7),
      Q => cnt_reg(7),
      R => \cnt[7]_i_1_n_0\
    );
fall_en1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => fall_en1,
      CO(2) => fall_en1_carry_n_1,
      CO(1) => fall_en1_carry_n_2,
      CO(0) => fall_en1_carry_n_3,
      CYINIT => '1',
      DI(3) => fall_en1_carry_i_1_n_0,
      DI(2) => fall_en1_carry_i_2_n_0,
      DI(1) => fall_en1_carry_i_3_n_0,
      DI(0) => fall_en1_carry_i_4_n_0,
      O(3 downto 0) => NLW_fall_en1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => fall_en1_carry_i_5_n_0,
      S(2) => fall_en1_carry_i_6_n_0,
      S(1) => fall_en1_carry_i_7_n_0,
      S(0) => fall_en1_carry_i_8_n_0
    );
fall_en1_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => cnt_reg(7),
      I1 => fall_en1_carry_0(7),
      I2 => cnt_reg(6),
      I3 => fall_en1_carry_0(6),
      O => fall_en1_carry_i_1_n_0
    );
fall_en1_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => cnt_reg(5),
      I1 => fall_en1_carry_0(5),
      I2 => cnt_reg(4),
      I3 => fall_en1_carry_0(4),
      O => fall_en1_carry_i_2_n_0
    );
fall_en1_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => cnt_reg(3),
      I1 => fall_en1_carry_0(3),
      I2 => cnt_reg(2),
      I3 => fall_en1_carry_0(2),
      O => fall_en1_carry_i_3_n_0
    );
fall_en1_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => cnt_reg(1),
      I1 => fall_en1_carry_0(1),
      I2 => cnt_reg(0),
      I3 => fall_en1_carry_0(0),
      O => fall_en1_carry_i_4_n_0
    );
fall_en1_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => fall_en1_carry_0(7),
      I1 => cnt_reg(7),
      I2 => fall_en1_carry_0(6),
      I3 => cnt_reg(6),
      O => fall_en1_carry_i_5_n_0
    );
fall_en1_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => fall_en1_carry_0(5),
      I1 => cnt_reg(5),
      I2 => fall_en1_carry_0(4),
      I3 => cnt_reg(4),
      O => fall_en1_carry_i_6_n_0
    );
fall_en1_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => fall_en1_carry_0(3),
      I1 => cnt_reg(3),
      I2 => fall_en1_carry_0(2),
      I3 => cnt_reg(2),
      O => fall_en1_carry_i_7_n_0
    );
fall_en1_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => fall_en1_carry_0(1),
      I1 => cnt_reg(1),
      I2 => fall_en1_carry_0(0),
      I3 => cnt_reg(0),
      O => fall_en1_carry_i_8_n_0
    );
fall_en_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00400000"
    )
        port map (
      I0 => phase_reg_n_0,
      I1 => fall_en1,
      I2 => s00_axi_aresetn,
      I3 => rise_en_reg_1,
      I4 => clk_div_en,
      O => fall_en_i_1_n_0
    );
fall_en_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => fall_en_i_1_n_0,
      Q => fall_en,
      R => '0'
    );
phase_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00600000"
    )
        port map (
      I0 => phase_reg_n_0,
      I1 => fall_en1,
      I2 => s00_axi_aresetn,
      I3 => rise_en_reg_1,
      I4 => clk_div_en,
      O => phase_i_1_n_0
    );
phase_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => phase_i_1_n_0,
      Q => phase_reg_n_0,
      R => '0'
    );
rise_en_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => fall_en1,
      I1 => phase_reg_n_0,
      I2 => clk_div_en,
      I3 => rise_en_reg_1,
      I4 => s00_axi_aresetn,
      O => rise_en_i_1_n_0
    );
rise_en_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rise_en_i_1_n_0,
      Q => \^e\(0),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_cs_ctrl is
  port (
    cs_n : out STD_LOGIC;
    cs_n_reg_0 : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_cs_ctrl : entity is "spi_cs_ctrl";
end design_1_spi_controller_0_0_spi_cs_ctrl;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_cs_ctrl is
begin
cs_n_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => cs_n_reg_0,
      Q => cs_n,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_fsm is
  port (
    assert_cs : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    sclk : out STD_LOGIC;
    load_reg_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    \axi_araddr_reg[4]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    clk_div_en : out STD_LOGIC;
    \FSM_onehot_current_state_reg[1]_0\ : out STD_LOGIC;
    s00_axi_aresetn_0 : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \FSM_onehot_current_state_reg[1]_1\ : out STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    \cnt_reg[4]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    fall_en : in STD_LOGIC;
    axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \axi_rdata_reg[0]\ : in STD_LOGIC;
    \cnt_reg[0]_0\ : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    sclk_reg_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    cs_n : in STD_LOGIC;
    p_5_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    start : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \tx_sr_reg[15]\ : in STD_LOGIC_VECTOR ( 14 downto 0 );
    done_latched_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    done_latched : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_fsm : entity is "spi_fsm";
end design_1_spi_controller_0_0_spi_fsm;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_fsm is
  signal \FSM_onehot_current_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \^fsm_onehot_current_state_reg[1]_0\ : STD_LOGIC;
  signal \^assert_cs\ : STD_LOGIC;
  signal \^clk_div_en\ : STD_LOGIC;
  signal cnt : STD_LOGIC;
  signal \cnt[4]_i_1__0_n_0\ : STD_LOGIC;
  signal cnt_reg : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal latch_rx0 : STD_LOGIC;
  signal load0 : STD_LOGIC;
  signal \p_0_in__1\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \^sclk\ : STD_LOGIC;
  signal sclk_i_1_n_0 : STD_LOGIC;
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[0]\ : label is "IDLE:001,TRANSFER:100,DONE:010,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[1]\ : label is "IDLE:001,TRANSFER:100,DONE:010,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[2]\ : label is "IDLE:001,TRANSFER:100,DONE:010,";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cnt[1]_i_1__0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \cnt[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \cnt[3]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \cnt[4]_i_3\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \tx_sr[10]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \tx_sr[11]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \tx_sr[12]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \tx_sr[13]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \tx_sr[14]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \tx_sr[15]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \tx_sr[15]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \tx_sr[1]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \tx_sr[2]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \tx_sr[3]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \tx_sr[4]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \tx_sr[5]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \tx_sr[6]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \tx_sr[7]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \tx_sr[8]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \tx_sr[9]_i_1\ : label is "soft_lutpair9";
begin
  \FSM_onehot_current_state_reg[1]_0\ <= \^fsm_onehot_current_state_reg[1]_0\;
  assert_cs <= \^assert_cs\;
  clk_div_en <= \^clk_div_en\;
  sclk <= \^sclk\;
\FSM_onehot_current_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF0444"
    )
        port map (
      I0 => latch_rx0,
      I1 => cnt,
      I2 => p_5_in(0),
      I3 => start,
      I4 => \^fsm_onehot_current_state_reg[1]_0\,
      O => \FSM_onehot_current_state[0]_i_1_n_0\
    );
\FSM_onehot_current_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAA8888888"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => latch_rx0,
      I2 => cnt,
      I3 => p_5_in(0),
      I4 => start,
      I5 => \^fsm_onehot_current_state_reg[1]_0\,
      O => \FSM_onehot_current_state[1]_i_1_n_0\
    );
\FSM_onehot_current_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCCCDDDDCCCCC888"
    )
        port map (
      I0 => latch_rx0,
      I1 => cnt,
      I2 => p_5_in(0),
      I3 => start,
      I4 => \^fsm_onehot_current_state_reg[1]_0\,
      I5 => \^clk_div_en\,
      O => \FSM_onehot_current_state[2]_i_1_n_0\
    );
\FSM_onehot_current_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_current_state[0]_i_1_n_0\,
      Q => cnt,
      S => SR(0)
    );
\FSM_onehot_current_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_current_state[1]_i_1_n_0\,
      Q => \^fsm_onehot_current_state_reg[1]_0\,
      R => SR(0)
    );
\FSM_onehot_current_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_current_state[2]_i_1_n_0\,
      Q => \^clk_div_en\,
      R => SR(0)
    );
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF40404000"
    )
        port map (
      I0 => axi_araddr(2),
      I1 => axi_araddr(1),
      I2 => axi_araddr(0),
      I3 => \^clk_div_en\,
      I4 => \^fsm_onehot_current_state_reg[1]_0\,
      I5 => \axi_rdata_reg[0]\,
      O => \axi_araddr_reg[4]\(0)
    );
\cnt[0]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cnt_reg(0),
      O => \p_0_in__1\(0)
    );
\cnt[1]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => cnt_reg(0),
      I1 => cnt_reg(1),
      O => \p_0_in__1\(1)
    );
\cnt[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => cnt_reg(0),
      I1 => cnt_reg(1),
      I2 => cnt_reg(2),
      O => \p_0_in__1\(2)
    );
\cnt[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => cnt_reg(3),
      I1 => cnt_reg(0),
      I2 => cnt_reg(1),
      I3 => cnt_reg(2),
      O => \p_0_in__1\(3)
    );
\cnt[4]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FB"
    )
        port map (
      I0 => cnt,
      I1 => s00_axi_aresetn,
      I2 => \cnt_reg[0]_0\,
      O => \cnt[4]_i_1__0_n_0\
    );
\cnt[4]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => cnt_reg(4),
      I1 => cnt_reg(2),
      I2 => cnt_reg(1),
      I3 => cnt_reg(0),
      I4 => cnt_reg(3),
      O => \p_0_in__1\(4)
    );
\cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \cnt_reg[4]_0\(0),
      D => \p_0_in__1\(0),
      Q => cnt_reg(0),
      R => \cnt[4]_i_1__0_n_0\
    );
\cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \cnt_reg[4]_0\(0),
      D => \p_0_in__1\(1),
      Q => cnt_reg(1),
      R => \cnt[4]_i_1__0_n_0\
    );
\cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \cnt_reg[4]_0\(0),
      D => \p_0_in__1\(2),
      Q => cnt_reg(2),
      R => \cnt[4]_i_1__0_n_0\
    );
\cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \cnt_reg[4]_0\(0),
      D => \p_0_in__1\(3),
      Q => cnt_reg(3),
      R => \cnt[4]_i_1__0_n_0\
    );
\cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \cnt_reg[4]_0\(0),
      D => \p_0_in__1\(4),
      Q => cnt_reg(4),
      R => \cnt[4]_i_1__0_n_0\
    );
cs_n_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFDDFD"
    )
        port map (
      I0 => s00_axi_aresetn,
      I1 => \cnt_reg[0]_0\,
      I2 => cs_n,
      I3 => \^assert_cs\,
      I4 => \^fsm_onehot_current_state_reg[1]_0\,
      O => s00_axi_aresetn_0
    );
done_latched_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFFAAAAAAAA"
    )
        port map (
      I0 => \^fsm_onehot_current_state_reg[1]_0\,
      I1 => axi_araddr(2),
      I2 => axi_araddr(1),
      I3 => axi_araddr(0),
      I4 => done_latched_reg(0),
      I5 => done_latched,
      O => \FSM_onehot_current_state_reg[1]_1\
    );
latch_rx_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000080000000"
    )
        port map (
      I0 => \cnt_reg[4]_0\(0),
      I1 => cnt_reg(3),
      I2 => cnt_reg(0),
      I3 => cnt_reg(1),
      I4 => cnt_reg(2),
      I5 => cnt_reg(4),
      O => latch_rx0
    );
latch_rx_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => latch_rx0,
      Q => E(0),
      R => SR(0)
    );
load_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => cnt,
      I1 => p_5_in(0),
      I2 => start,
      O => load0
    );
load_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => load0,
      Q => \^assert_cs\,
      R => SR(0)
    );
sclk_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFDFDFFFDF"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => \cnt_reg[0]_0\,
      I2 => s00_axi_aresetn,
      I3 => \^sclk\,
      I4 => fall_en,
      I5 => sclk_reg_0(0),
      O => sclk_i_1_n_0
    );
sclk_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => sclk_i_1_n_0,
      Q => \^sclk\,
      R => '0'
    );
\tx_sr[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^assert_cs\,
      I1 => Q(0),
      O => D(0)
    );
\tx_sr[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(10),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(9),
      O => D(10)
    );
\tx_sr[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(11),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(10),
      O => D(11)
    );
\tx_sr[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(12),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(11),
      O => D(12)
    );
\tx_sr[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(13),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(12),
      O => D(13)
    );
\tx_sr[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(14),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(13),
      O => D(14)
    );
\tx_sr[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \^assert_cs\,
      I1 => fall_en,
      O => load_reg_0(0)
    );
\tx_sr[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(15),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(14),
      O => D(15)
    );
\tx_sr[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(1),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(0),
      O => D(1)
    );
\tx_sr[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(2),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(1),
      O => D(2)
    );
\tx_sr[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(3),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(2),
      O => D(3)
    );
\tx_sr[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(4),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(3),
      O => D(4)
    );
\tx_sr[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(5),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(4),
      O => D(5)
    );
\tx_sr[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(6),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(5),
      O => D(6)
    );
\tx_sr[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(7),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(6),
      O => D(7)
    );
\tx_sr[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(8),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(7),
      O => D(8)
    );
\tx_sr[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(9),
      I1 => \^assert_cs\,
      I2 => \tx_sr_reg[15]\(8),
      O => D(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_shift_reg is
  port (
    mosi : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    \tx_data_reg[0]\ : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \rx_data_reg[15]_0\ : out STD_LOGIC_VECTOR ( 14 downto 0 );
    \tx_sr_reg[14]_0\ : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \axi_rdata_reg[7]\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \rx_data_reg[0]_0\ : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    capture_rx_next : in STD_LOGIC;
    \rx_data_latched_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \axi_rdata_reg[8]\ : in STD_LOGIC;
    done_latched : in STD_LOGIC;
    p_5_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    fall_en : in STD_LOGIC;
    assert_cs : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    \tx_sr_reg[15]_0\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \rx_sr_reg[15]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    miso : in STD_LOGIC;
    \rx_data_reg[15]_1\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_shift_reg : entity is "spi_shift_reg";
end design_1_spi_controller_0_0_spi_shift_reg;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_shift_reg is
  signal \^d\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal \^mosi\ : STD_LOGIC;
  signal mosi_i_2_n_0 : STD_LOGIC;
  signal p_2_in : STD_LOGIC;
  signal rx_data : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal rx_sr : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \rx_data_latched[0]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \rx_data_latched[10]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \rx_data_latched[11]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \rx_data_latched[12]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \rx_data_latched[13]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \rx_data_latched[14]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \rx_data_latched[15]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \rx_data_latched[1]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \rx_data_latched[2]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rx_data_latched[3]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rx_data_latched[4]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \rx_data_latched[5]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \rx_data_latched[6]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \rx_data_latched[7]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \rx_data_latched[8]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \rx_data_latched[9]_i_1\ : label is "soft_lutpair17";
begin
  D(15 downto 0) <= \^d\(15 downto 0);
  SR(0) <= \^sr\(0);
  mosi <= \^mosi\;
\axi_rdata[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"33E200E200000000"
    )
        port map (
      I0 => Q(0),
      I1 => axi_araddr(0),
      I2 => \^d\(0),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[7]\(0),
      I5 => axi_araddr(2),
      O => \tx_data_reg[0]\
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8FFB800"
    )
        port map (
      I0 => rx_data(10),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(10),
      I3 => axi_araddr(0),
      I4 => Q(10),
      I5 => \axi_rdata_reg[8]\,
      O => \rx_data_reg[15]_0\(9)
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8FFB800"
    )
        port map (
      I0 => rx_data(11),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(11),
      I3 => axi_araddr(0),
      I4 => Q(11),
      I5 => \axi_rdata_reg[8]\,
      O => \rx_data_reg[15]_0\(10)
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8FFB800"
    )
        port map (
      I0 => rx_data(12),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(12),
      I3 => axi_araddr(0),
      I4 => Q(12),
      I5 => \axi_rdata_reg[8]\,
      O => \rx_data_reg[15]_0\(11)
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8FFB800"
    )
        port map (
      I0 => rx_data(13),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(13),
      I3 => axi_araddr(0),
      I4 => Q(13),
      I5 => \axi_rdata_reg[8]\,
      O => \rx_data_reg[15]_0\(12)
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8FFB800"
    )
        port map (
      I0 => rx_data(14),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(14),
      I3 => axi_araddr(0),
      I4 => Q(14),
      I5 => \axi_rdata_reg[8]\,
      O => \rx_data_reg[15]_0\(13)
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8FFB800"
    )
        port map (
      I0 => rx_data(15),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(15),
      I3 => axi_araddr(0),
      I4 => Q(15),
      I5 => \axi_rdata_reg[8]\,
      O => \rx_data_reg[15]_0\(14)
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8B88888BB88BBBB"
    )
        port map (
      I0 => \axi_rdata[1]_i_2_n_0\,
      I1 => axi_araddr(2),
      I2 => done_latched,
      I3 => p_5_in(0),
      I4 => axi_araddr(1),
      I5 => axi_araddr(0),
      O => \rx_data_reg[15]_0\(0)
    );
\axi_rdata[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \axi_rdata_reg[7]\(1),
      I1 => axi_araddr(1),
      I2 => \^d\(1),
      I3 => axi_araddr(0),
      I4 => Q(1),
      O => \axi_rdata[1]_i_2_n_0\
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A008F8F0A008585"
    )
        port map (
      I0 => axi_araddr(2),
      I1 => \axi_rdata_reg[7]\(2),
      I2 => axi_araddr(1),
      I3 => \^d\(2),
      I4 => axi_araddr(0),
      I5 => Q(2),
      O => \rx_data_reg[15]_0\(1)
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F0A0C00000A0C0"
    )
        port map (
      I0 => \axi_rdata_reg[7]\(3),
      I1 => Q(3),
      I2 => axi_araddr(2),
      I3 => axi_araddr(1),
      I4 => axi_araddr(0),
      I5 => \^d\(3),
      O => \rx_data_reg[15]_0\(2)
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F0A0C00000A0C0"
    )
        port map (
      I0 => \axi_rdata_reg[7]\(4),
      I1 => Q(4),
      I2 => axi_araddr(2),
      I3 => axi_araddr(1),
      I4 => axi_araddr(0),
      I5 => \^d\(4),
      O => \rx_data_reg[15]_0\(3)
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F0A0C00000A0C0"
    )
        port map (
      I0 => \axi_rdata_reg[7]\(5),
      I1 => Q(5),
      I2 => axi_araddr(2),
      I3 => axi_araddr(1),
      I4 => axi_araddr(0),
      I5 => \^d\(5),
      O => \rx_data_reg[15]_0\(4)
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F0A0C00000A0C0"
    )
        port map (
      I0 => \axi_rdata_reg[7]\(6),
      I1 => Q(6),
      I2 => axi_araddr(2),
      I3 => axi_araddr(1),
      I4 => axi_araddr(0),
      I5 => \^d\(6),
      O => \rx_data_reg[15]_0\(5)
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F0A0C00000A0C0"
    )
        port map (
      I0 => \axi_rdata_reg[7]\(7),
      I1 => Q(7),
      I2 => axi_araddr(2),
      I3 => axi_araddr(1),
      I4 => axi_araddr(0),
      I5 => \^d\(7),
      O => \rx_data_reg[15]_0\(6)
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8FFB800"
    )
        port map (
      I0 => rx_data(8),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(8),
      I3 => axi_araddr(0),
      I4 => Q(8),
      I5 => \axi_rdata_reg[8]\,
      O => \rx_data_reg[15]_0\(7)
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000B8FFB800"
    )
        port map (
      I0 => rx_data(9),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(9),
      I3 => axi_araddr(0),
      I4 => Q(9),
      I5 => \axi_rdata_reg[8]\,
      O => \rx_data_reg[15]_0\(8)
    );
mosi_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \rx_data_reg[0]_0\,
      I1 => s00_axi_aresetn,
      O => \^sr\(0)
    );
mosi_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => p_2_in,
      I1 => fall_en,
      I2 => assert_cs,
      I3 => \^mosi\,
      O => mosi_i_2_n_0
    );
mosi_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => mosi_i_2_n_0,
      Q => \^mosi\,
      R => \^sr\(0)
    );
\rx_data_latched[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(0),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(0),
      O => \^d\(0)
    );
\rx_data_latched[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(10),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(10),
      O => \^d\(10)
    );
\rx_data_latched[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(11),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(11),
      O => \^d\(11)
    );
\rx_data_latched[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(12),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(12),
      O => \^d\(12)
    );
\rx_data_latched[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(13),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(13),
      O => \^d\(13)
    );
\rx_data_latched[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(14),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(14),
      O => \^d\(14)
    );
\rx_data_latched[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(15),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(15),
      O => \^d\(15)
    );
\rx_data_latched[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(1),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(1),
      O => \^d\(1)
    );
\rx_data_latched[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(2),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(2),
      O => \^d\(2)
    );
\rx_data_latched[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(3),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(3),
      O => \^d\(3)
    );
\rx_data_latched[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(4),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(4),
      O => \^d\(4)
    );
\rx_data_latched[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(5),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(5),
      O => \^d\(5)
    );
\rx_data_latched[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(6),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(6),
      O => \^d\(6)
    );
\rx_data_latched[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(7),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(7),
      O => \^d\(7)
    );
\rx_data_latched[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(8),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(8),
      O => \^d\(8)
    );
\rx_data_latched[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rx_data(9),
      I1 => capture_rx_next,
      I2 => \rx_data_latched_reg[15]\(9),
      O => \^d\(9)
    );
\rx_data_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(0),
      Q => rx_data(0),
      R => \^sr\(0)
    );
\rx_data_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(10),
      Q => rx_data(10),
      R => \^sr\(0)
    );
\rx_data_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(11),
      Q => rx_data(11),
      R => \^sr\(0)
    );
\rx_data_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(12),
      Q => rx_data(12),
      R => \^sr\(0)
    );
\rx_data_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(13),
      Q => rx_data(13),
      R => \^sr\(0)
    );
\rx_data_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(14),
      Q => rx_data(14),
      R => \^sr\(0)
    );
\rx_data_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(15),
      Q => rx_data(15),
      R => \^sr\(0)
    );
\rx_data_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(1),
      Q => rx_data(1),
      R => \^sr\(0)
    );
\rx_data_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(2),
      Q => rx_data(2),
      R => \^sr\(0)
    );
\rx_data_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(3),
      Q => rx_data(3),
      R => \^sr\(0)
    );
\rx_data_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(4),
      Q => rx_data(4),
      R => \^sr\(0)
    );
\rx_data_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(5),
      Q => rx_data(5),
      R => \^sr\(0)
    );
\rx_data_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(6),
      Q => rx_data(6),
      R => \^sr\(0)
    );
\rx_data_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(7),
      Q => rx_data(7),
      R => \^sr\(0)
    );
\rx_data_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(8),
      Q => rx_data(8),
      R => \^sr\(0)
    );
\rx_data_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_sr(9),
      Q => rx_data(9),
      R => \^sr\(0)
    );
\rx_sr_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => miso,
      Q => rx_sr(0),
      R => \^sr\(0)
    );
\rx_sr_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(9),
      Q => rx_sr(10),
      R => \^sr\(0)
    );
\rx_sr_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(10),
      Q => rx_sr(11),
      R => \^sr\(0)
    );
\rx_sr_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(11),
      Q => rx_sr(12),
      R => \^sr\(0)
    );
\rx_sr_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(12),
      Q => rx_sr(13),
      R => \^sr\(0)
    );
\rx_sr_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(13),
      Q => rx_sr(14),
      R => \^sr\(0)
    );
\rx_sr_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(14),
      Q => rx_sr(15),
      R => \^sr\(0)
    );
\rx_sr_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(0),
      Q => rx_sr(1),
      R => \^sr\(0)
    );
\rx_sr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(1),
      Q => rx_sr(2),
      R => \^sr\(0)
    );
\rx_sr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(2),
      Q => rx_sr(3),
      R => \^sr\(0)
    );
\rx_sr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(3),
      Q => rx_sr(4),
      R => \^sr\(0)
    );
\rx_sr_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(4),
      Q => rx_sr(5),
      R => \^sr\(0)
    );
\rx_sr_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(5),
      Q => rx_sr(6),
      R => \^sr\(0)
    );
\rx_sr_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(6),
      Q => rx_sr(7),
      R => \^sr\(0)
    );
\rx_sr_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(7),
      Q => rx_sr(8),
      R => \^sr\(0)
    );
\rx_sr_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(8),
      Q => rx_sr(9),
      R => \^sr\(0)
    );
\tx_sr_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(0),
      Q => \tx_sr_reg[14]_0\(0),
      R => \^sr\(0)
    );
\tx_sr_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(10),
      Q => \tx_sr_reg[14]_0\(10),
      R => \^sr\(0)
    );
\tx_sr_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(11),
      Q => \tx_sr_reg[14]_0\(11),
      R => \^sr\(0)
    );
\tx_sr_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(12),
      Q => \tx_sr_reg[14]_0\(12),
      R => \^sr\(0)
    );
\tx_sr_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(13),
      Q => \tx_sr_reg[14]_0\(13),
      R => \^sr\(0)
    );
\tx_sr_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(14),
      Q => \tx_sr_reg[14]_0\(14),
      R => \^sr\(0)
    );
\tx_sr_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(15),
      Q => p_2_in,
      R => \^sr\(0)
    );
\tx_sr_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(1),
      Q => \tx_sr_reg[14]_0\(1),
      R => \^sr\(0)
    );
\tx_sr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(2),
      Q => \tx_sr_reg[14]_0\(2),
      R => \^sr\(0)
    );
\tx_sr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(3),
      Q => \tx_sr_reg[14]_0\(3),
      R => \^sr\(0)
    );
\tx_sr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(4),
      Q => \tx_sr_reg[14]_0\(4),
      R => \^sr\(0)
    );
\tx_sr_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(5),
      Q => \tx_sr_reg[14]_0\(5),
      R => \^sr\(0)
    );
\tx_sr_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(6),
      Q => \tx_sr_reg[14]_0\(6),
      R => \^sr\(0)
    );
\tx_sr_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(7),
      Q => \tx_sr_reg[14]_0\(7),
      R => \^sr\(0)
    );
\tx_sr_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(8),
      Q => \tx_sr_reg[14]_0\(8),
      R => \^sr\(0)
    );
\tx_sr_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \tx_sr_reg[15]_0\(9),
      Q => \tx_sr_reg[14]_0\(9),
      R => \^sr\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_master is
  port (
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    sclk : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    mosi : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \rx_data_reg[15]\ : out STD_LOGIC_VECTOR ( 15 downto 0 );
    done : out STD_LOGIC;
    \FSM_onehot_current_state_reg[1]\ : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \axi_rdata_reg[7]\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \rx_data_reg[0]\ : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    p_5_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    start : in STD_LOGIC;
    capture_rx_next : in STD_LOGIC;
    \rx_data_latched_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \axi_rdata_reg[8]\ : in STD_LOGIC;
    done_latched : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    miso : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_master : entity is "spi_master";
end design_1_spi_controller_0_0_spi_master;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_master is
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal assert_cs : STD_LOGIC;
  signal clk_div_en : STD_LOGIC;
  signal cnt0 : STD_LOGIC;
  signal \^cs_n\ : STD_LOGIC;
  signal fall_en : STD_LOGIC;
  signal latch_rx : STD_LOGIC;
  signal rise_en : STD_LOGIC;
  signal spi_fsm_1_n_10 : STD_LOGIC;
  signal spi_fsm_1_n_11 : STD_LOGIC;
  signal spi_fsm_1_n_12 : STD_LOGIC;
  signal spi_fsm_1_n_13 : STD_LOGIC;
  signal spi_fsm_1_n_14 : STD_LOGIC;
  signal spi_fsm_1_n_15 : STD_LOGIC;
  signal spi_fsm_1_n_16 : STD_LOGIC;
  signal spi_fsm_1_n_17 : STD_LOGIC;
  signal spi_fsm_1_n_18 : STD_LOGIC;
  signal spi_fsm_1_n_19 : STD_LOGIC;
  signal spi_fsm_1_n_20 : STD_LOGIC;
  signal spi_fsm_1_n_21 : STD_LOGIC;
  signal spi_fsm_1_n_22 : STD_LOGIC;
  signal spi_fsm_1_n_23 : STD_LOGIC;
  signal spi_fsm_1_n_3 : STD_LOGIC;
  signal spi_fsm_1_n_7 : STD_LOGIC;
  signal spi_fsm_1_n_8 : STD_LOGIC;
  signal spi_fsm_1_n_9 : STD_LOGIC;
  signal spi_shift_reg_1_n_2 : STD_LOGIC;
  signal spi_shift_reg_1_n_34 : STD_LOGIC;
  signal spi_shift_reg_1_n_35 : STD_LOGIC;
  signal spi_shift_reg_1_n_36 : STD_LOGIC;
  signal spi_shift_reg_1_n_37 : STD_LOGIC;
  signal spi_shift_reg_1_n_38 : STD_LOGIC;
  signal spi_shift_reg_1_n_39 : STD_LOGIC;
  signal spi_shift_reg_1_n_40 : STD_LOGIC;
  signal spi_shift_reg_1_n_41 : STD_LOGIC;
  signal spi_shift_reg_1_n_42 : STD_LOGIC;
  signal spi_shift_reg_1_n_43 : STD_LOGIC;
  signal spi_shift_reg_1_n_44 : STD_LOGIC;
  signal spi_shift_reg_1_n_45 : STD_LOGIC;
  signal spi_shift_reg_1_n_46 : STD_LOGIC;
  signal spi_shift_reg_1_n_47 : STD_LOGIC;
  signal spi_shift_reg_1_n_48 : STD_LOGIC;
begin
  SR(0) <= \^sr\(0);
  cs_n <= \^cs_n\;
spi_clk_div_1: entity work.design_1_spi_controller_0_0_spi_clk_div
     port map (
      E(0) => rise_en,
      clk_div_en => clk_div_en,
      fall_en => fall_en,
      fall_en1_carry_0(7 downto 0) => \axi_rdata_reg[7]\(7 downto 0),
      rise_en_reg_0(0) => cnt0,
      rise_en_reg_1 => \rx_data_reg[0]\,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn
    );
spi_cs_ctrl_1: entity work.design_1_spi_controller_0_0_spi_cs_ctrl
     port map (
      cs_n => \^cs_n\,
      cs_n_reg_0 => spi_fsm_1_n_7,
      s00_axi_aclk => s00_axi_aclk
    );
spi_fsm_1: entity work.design_1_spi_controller_0_0_spi_fsm
     port map (
      D(15) => spi_fsm_1_n_8,
      D(14) => spi_fsm_1_n_9,
      D(13) => spi_fsm_1_n_10,
      D(12) => spi_fsm_1_n_11,
      D(11) => spi_fsm_1_n_12,
      D(10) => spi_fsm_1_n_13,
      D(9) => spi_fsm_1_n_14,
      D(8) => spi_fsm_1_n_15,
      D(7) => spi_fsm_1_n_16,
      D(6) => spi_fsm_1_n_17,
      D(5) => spi_fsm_1_n_18,
      D(4) => spi_fsm_1_n_19,
      D(3) => spi_fsm_1_n_20,
      D(2) => spi_fsm_1_n_21,
      D(1) => spi_fsm_1_n_22,
      D(0) => spi_fsm_1_n_23,
      E(0) => latch_rx,
      \FSM_onehot_current_state_reg[1]_0\ => done,
      \FSM_onehot_current_state_reg[1]_1\ => \FSM_onehot_current_state_reg[1]\,
      Q(15 downto 0) => Q(15 downto 0),
      SR(0) => \^sr\(0),
      assert_cs => assert_cs,
      axi_araddr(2 downto 0) => axi_araddr(2 downto 0),
      \axi_araddr_reg[4]\(0) => \rx_data_reg[15]\(0),
      \axi_rdata_reg[0]\ => spi_shift_reg_1_n_2,
      clk_div_en => clk_div_en,
      \cnt_reg[0]_0\ => \rx_data_reg[0]\,
      \cnt_reg[4]_0\(0) => cnt0,
      cs_n => \^cs_n\,
      done_latched => done_latched,
      done_latched_reg(0) => E(0),
      fall_en => fall_en,
      load_reg_0(0) => spi_fsm_1_n_3,
      p_5_in(0) => p_5_in(0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_aresetn_0 => spi_fsm_1_n_7,
      sclk => sclk,
      sclk_reg_0(0) => rise_en,
      start => start,
      \tx_sr_reg[15]\(14) => spi_shift_reg_1_n_34,
      \tx_sr_reg[15]\(13) => spi_shift_reg_1_n_35,
      \tx_sr_reg[15]\(12) => spi_shift_reg_1_n_36,
      \tx_sr_reg[15]\(11) => spi_shift_reg_1_n_37,
      \tx_sr_reg[15]\(10) => spi_shift_reg_1_n_38,
      \tx_sr_reg[15]\(9) => spi_shift_reg_1_n_39,
      \tx_sr_reg[15]\(8) => spi_shift_reg_1_n_40,
      \tx_sr_reg[15]\(7) => spi_shift_reg_1_n_41,
      \tx_sr_reg[15]\(6) => spi_shift_reg_1_n_42,
      \tx_sr_reg[15]\(5) => spi_shift_reg_1_n_43,
      \tx_sr_reg[15]\(4) => spi_shift_reg_1_n_44,
      \tx_sr_reg[15]\(3) => spi_shift_reg_1_n_45,
      \tx_sr_reg[15]\(2) => spi_shift_reg_1_n_46,
      \tx_sr_reg[15]\(1) => spi_shift_reg_1_n_47,
      \tx_sr_reg[15]\(0) => spi_shift_reg_1_n_48
    );
spi_shift_reg_1: entity work.design_1_spi_controller_0_0_spi_shift_reg
     port map (
      D(15 downto 0) => D(15 downto 0),
      E(0) => spi_fsm_1_n_3,
      Q(15 downto 0) => Q(15 downto 0),
      SR(0) => \^sr\(0),
      assert_cs => assert_cs,
      axi_araddr(2 downto 0) => axi_araddr(2 downto 0),
      \axi_rdata_reg[7]\(7 downto 0) => \axi_rdata_reg[7]\(7 downto 0),
      \axi_rdata_reg[8]\ => \axi_rdata_reg[8]\,
      capture_rx_next => capture_rx_next,
      done_latched => done_latched,
      fall_en => fall_en,
      miso => miso,
      mosi => mosi,
      p_5_in(0) => p_5_in(0),
      \rx_data_latched_reg[15]\(15 downto 0) => \rx_data_latched_reg[15]\(15 downto 0),
      \rx_data_reg[0]_0\ => \rx_data_reg[0]\,
      \rx_data_reg[15]_0\(14 downto 0) => \rx_data_reg[15]\(15 downto 1),
      \rx_data_reg[15]_1\(0) => latch_rx,
      \rx_sr_reg[15]_0\(0) => rise_en,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      \tx_data_reg[0]\ => spi_shift_reg_1_n_2,
      \tx_sr_reg[14]_0\(14) => spi_shift_reg_1_n_34,
      \tx_sr_reg[14]_0\(13) => spi_shift_reg_1_n_35,
      \tx_sr_reg[14]_0\(12) => spi_shift_reg_1_n_36,
      \tx_sr_reg[14]_0\(11) => spi_shift_reg_1_n_37,
      \tx_sr_reg[14]_0\(10) => spi_shift_reg_1_n_38,
      \tx_sr_reg[14]_0\(9) => spi_shift_reg_1_n_39,
      \tx_sr_reg[14]_0\(8) => spi_shift_reg_1_n_40,
      \tx_sr_reg[14]_0\(7) => spi_shift_reg_1_n_41,
      \tx_sr_reg[14]_0\(6) => spi_shift_reg_1_n_42,
      \tx_sr_reg[14]_0\(5) => spi_shift_reg_1_n_43,
      \tx_sr_reg[14]_0\(4) => spi_shift_reg_1_n_44,
      \tx_sr_reg[14]_0\(3) => spi_shift_reg_1_n_45,
      \tx_sr_reg[14]_0\(2) => spi_shift_reg_1_n_46,
      \tx_sr_reg[14]_0\(1) => spi_shift_reg_1_n_47,
      \tx_sr_reg[14]_0\(0) => spi_shift_reg_1_n_48,
      \tx_sr_reg[15]_0\(15) => spi_fsm_1_n_8,
      \tx_sr_reg[15]_0\(14) => spi_fsm_1_n_9,
      \tx_sr_reg[15]_0\(13) => spi_fsm_1_n_10,
      \tx_sr_reg[15]_0\(12) => spi_fsm_1_n_11,
      \tx_sr_reg[15]_0\(11) => spi_fsm_1_n_12,
      \tx_sr_reg[15]_0\(10) => spi_fsm_1_n_13,
      \tx_sr_reg[15]_0\(9) => spi_fsm_1_n_14,
      \tx_sr_reg[15]_0\(8) => spi_fsm_1_n_15,
      \tx_sr_reg[15]_0\(7) => spi_fsm_1_n_16,
      \tx_sr_reg[15]_0\(6) => spi_fsm_1_n_17,
      \tx_sr_reg[15]_0\(5) => spi_fsm_1_n_18,
      \tx_sr_reg[15]_0\(4) => spi_fsm_1_n_19,
      \tx_sr_reg[15]_0\(3) => spi_fsm_1_n_20,
      \tx_sr_reg[15]_0\(2) => spi_fsm_1_n_21,
      \tx_sr_reg[15]_0\(1) => spi_fsm_1_n_22,
      \tx_sr_reg[15]_0\(0) => spi_fsm_1_n_23
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    sclk : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    mosi : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    miso : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI : entity is "spi_controller_v1_0_S00_AXI";
end design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI is
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal axi_araddr : STD_LOGIC_VECTOR ( 4 downto 2 );
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal \axi_awaddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal \axi_rdata[15]_i_2_n_0\ : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal capture_rx_next : STD_LOGIC;
  signal clk_div : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \clk_div[7]_i_2_n_0\ : STD_LOGIC;
  signal clk_div_1 : STD_LOGIC;
  signal done : STD_LOGIC;
  signal done_latched : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal p_0_in_0 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal p_1_in : STD_LOGIC_VECTOR ( 15 downto 7 );
  signal p_5_in : STD_LOGIC_VECTOR ( 1 to 1 );
  signal reg_data_out : STD_LOGIC_VECTOR ( 30 downto 0 );
  signal rx_data_latched : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \rx_data_latched_reg_n_0_[0]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[10]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[11]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[12]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[13]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[14]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[15]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[1]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[2]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[3]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[4]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[5]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[6]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[7]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[8]\ : STD_LOGIC;
  signal \rx_data_latched_reg_n_0_[9]\ : STD_LOGIC;
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal \^s00_axi_rvalid\ : STD_LOGIC;
  signal slv_reg_rden : STD_LOGIC;
  signal spi_en_i_1_n_0 : STD_LOGIC;
  signal spi_en_i_2_n_0 : STD_LOGIC;
  signal spi_master_inst_n_0 : STD_LOGIC;
  signal spi_master_inst_n_37 : STD_LOGIC;
  signal start : STD_LOGIC;
  signal start_i_1_n_0 : STD_LOGIC;
  signal sw_rst_i_1_n_0 : STD_LOGIC;
  signal sw_rst_i_2_n_0 : STD_LOGIC;
  signal sw_rst_reg_n_0 : STD_LOGIC;
  signal tx_data : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \axi_araddr[3]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \axi_araddr[4]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of axi_awready_i_2 : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \axi_rdata[15]_i_2\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \clk_div[7]_i_2\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of sw_rst_i_2 : label is "soft_lutpair22";
begin
  S_AXI_ARREADY <= \^s_axi_arready\;
  S_AXI_AWREADY <= \^s_axi_awready\;
  S_AXI_WREADY <= \^s_axi_wready\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
  s00_axi_rvalid <= \^s00_axi_rvalid\;
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF88880FFF8888"
    )
        port map (
      I0 => s00_axi_bready,
      I1 => \^s00_axi_bvalid\,
      I2 => s00_axi_awvalid,
      I3 => s00_axi_wvalid,
      I4 => aw_en_reg_n_0,
      I5 => \^s_axi_awready\,
      O => aw_en_i_1_n_0
    );
aw_en_reg: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => aw_en_i_1_n_0,
      Q => aw_en_reg_n_0,
      S => p_0_in
    );
\axi_araddr[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(0),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => axi_araddr(2),
      O => \axi_araddr[2]_i_1_n_0\
    );
\axi_araddr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(1),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => axi_araddr(3),
      O => \axi_araddr[3]_i_1_n_0\
    );
\axi_araddr[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(2),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => axi_araddr(4),
      O => \axi_araddr[4]_i_1_n_0\
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[2]_i_1_n_0\,
      Q => axi_araddr(2),
      R => p_0_in
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => axi_araddr(3),
      R => p_0_in
    );
\axi_araddr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[4]_i_1_n_0\,
      Q => axi_araddr(4),
      R => p_0_in
    );
axi_arready_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^s_axi_arready\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_arready0,
      Q => \^s_axi_arready\,
      R => p_0_in
    );
\axi_awaddr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFF20000000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => \^s_axi_awready\,
      I2 => aw_en_reg_n_0,
      I3 => s00_axi_wvalid,
      I4 => s00_axi_awvalid,
      I5 => p_0_in_0(0),
      O => \axi_awaddr[2]_i_1_n_0\
    );
\axi_awaddr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFF20000000"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => \^s_axi_awready\,
      I2 => aw_en_reg_n_0,
      I3 => s00_axi_wvalid,
      I4 => s00_axi_awvalid,
      I5 => p_0_in_0(1),
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFF20000000"
    )
        port map (
      I0 => s00_axi_awaddr(2),
      I1 => \^s_axi_awready\,
      I2 => aw_en_reg_n_0,
      I3 => s00_axi_wvalid,
      I4 => s00_axi_awvalid,
      I5 => p_0_in_0(2),
      O => \axi_awaddr[4]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => p_0_in_0(0),
      R => p_0_in
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => p_0_in_0(1),
      R => p_0_in
    );
\axi_awaddr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[4]_i_1_n_0\,
      Q => p_0_in_0(2),
      R => p_0_in
    );
axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => p_0_in
    );
axi_awready_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => \^s_axi_awready\,
      I1 => aw_en_reg_n_0,
      I2 => s00_axi_wvalid,
      I3 => s00_axi_awvalid,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready0,
      Q => \^s_axi_awready\,
      R => p_0_in
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFF80008000"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => s00_axi_wvalid,
      I2 => \^s_axi_awready\,
      I3 => \^s_axi_wready\,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s00_axi_bvalid\,
      R => p_0_in
    );
\axi_rdata[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(4),
      O => \axi_rdata[15]_i_2_n_0\
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^s_axi_arready\,
      I2 => \^s00_axi_rvalid\,
      O => slv_reg_rden
    );
\axi_rdata[30]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      O => reg_data_out(30)
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(0),
      Q => s00_axi_rdata(0),
      R => p_0_in
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(10),
      Q => s00_axi_rdata(10),
      R => p_0_in
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(11),
      Q => s00_axi_rdata(11),
      R => p_0_in
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(12),
      Q => s00_axi_rdata(12),
      R => p_0_in
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(13),
      Q => s00_axi_rdata(13),
      R => p_0_in
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(14),
      Q => s00_axi_rdata(14),
      R => p_0_in
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(15),
      Q => s00_axi_rdata(15),
      R => p_0_in
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(1),
      Q => s00_axi_rdata(1),
      R => p_0_in
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(2),
      Q => s00_axi_rdata(2),
      R => p_0_in
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(30),
      Q => s00_axi_rdata(16),
      R => p_0_in
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(3),
      Q => s00_axi_rdata(3),
      R => p_0_in
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(4),
      Q => s00_axi_rdata(4),
      R => p_0_in
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(5),
      Q => s00_axi_rdata(5),
      R => p_0_in
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(6),
      Q => s00_axi_rdata(6),
      R => p_0_in
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(7),
      Q => s00_axi_rdata(7),
      R => p_0_in
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(8),
      Q => s00_axi_rdata(8),
      R => p_0_in
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(9),
      Q => s00_axi_rdata(9),
      R => p_0_in
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7444"
    )
        port map (
      I0 => s00_axi_rready,
      I1 => \^s00_axi_rvalid\,
      I2 => \^s_axi_arready\,
      I3 => s00_axi_arvalid,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^s00_axi_rvalid\,
      R => p_0_in
    );
axi_wready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => \^s_axi_wready\,
      I1 => aw_en_reg_n_0,
      I2 => s00_axi_wvalid,
      I3 => s00_axi_awvalid,
      O => axi_wready0
    );
axi_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_wready0,
      Q => \^s_axi_wready\,
      R => p_0_in
    );
capture_rx_next_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => done,
      Q => capture_rx_next,
      R => spi_master_inst_n_0
    );
\clk_div[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08000000"
    )
        port map (
      I0 => s00_axi_wstrb(0),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \clk_div[7]_i_2_n_0\,
      I4 => p_0_in_0(2),
      O => clk_div_1
    );
\clk_div[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => s00_axi_wvalid,
      I2 => \^s_axi_awready\,
      I3 => \^s_axi_wready\,
      O => \clk_div[7]_i_2_n_0\
    );
\clk_div_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(0),
      Q => clk_div(0),
      R => p_0_in
    );
\clk_div_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(1),
      Q => clk_div(1),
      R => p_0_in
    );
\clk_div_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(2),
      Q => clk_div(2),
      R => p_0_in
    );
\clk_div_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(3),
      Q => clk_div(3),
      R => p_0_in
    );
\clk_div_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(4),
      Q => clk_div(4),
      R => p_0_in
    );
\clk_div_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(5),
      Q => clk_div(5),
      R => p_0_in
    );
\clk_div_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(6),
      Q => clk_div(6),
      R => p_0_in
    );
\clk_div_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(7),
      Q => clk_div(7),
      R => p_0_in
    );
done_latched_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => spi_master_inst_n_37,
      Q => done_latched,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(0),
      Q => \rx_data_latched_reg_n_0_[0]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(10),
      Q => \rx_data_latched_reg_n_0_[10]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(11),
      Q => \rx_data_latched_reg_n_0_[11]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(12),
      Q => \rx_data_latched_reg_n_0_[12]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(13),
      Q => \rx_data_latched_reg_n_0_[13]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(14),
      Q => \rx_data_latched_reg_n_0_[14]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(15),
      Q => \rx_data_latched_reg_n_0_[15]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(1),
      Q => \rx_data_latched_reg_n_0_[1]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(2),
      Q => \rx_data_latched_reg_n_0_[2]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(3),
      Q => \rx_data_latched_reg_n_0_[3]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(4),
      Q => \rx_data_latched_reg_n_0_[4]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(5),
      Q => \rx_data_latched_reg_n_0_[5]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(6),
      Q => \rx_data_latched_reg_n_0_[6]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(7),
      Q => \rx_data_latched_reg_n_0_[7]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(8),
      Q => \rx_data_latched_reg_n_0_[8]\,
      R => spi_master_inst_n_0
    );
\rx_data_latched_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_data_latched(9),
      Q => \rx_data_latched_reg_n_0_[9]\,
      R => spi_master_inst_n_0
    );
spi_en_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_wdata(1),
      I1 => \clk_div[7]_i_2_n_0\,
      I2 => spi_en_i_2_n_0,
      I3 => p_5_in(1),
      O => spi_en_i_1_n_0
    );
spi_en_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFBF"
    )
        port map (
      I0 => p_0_in_0(2),
      I1 => s00_axi_wstrb(0),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      O => spi_en_i_2_n_0
    );
spi_en_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => spi_en_i_1_n_0,
      Q => p_5_in(1),
      R => p_0_in
    );
spi_master_inst: entity work.design_1_spi_controller_0_0_spi_master
     port map (
      D(15 downto 0) => rx_data_latched(15 downto 0),
      E(0) => slv_reg_rden,
      \FSM_onehot_current_state_reg[1]\ => spi_master_inst_n_37,
      Q(15 downto 0) => tx_data(15 downto 0),
      SR(0) => spi_master_inst_n_0,
      axi_araddr(2 downto 0) => axi_araddr(4 downto 2),
      \axi_rdata_reg[7]\(7 downto 0) => clk_div(7 downto 0),
      \axi_rdata_reg[8]\ => \axi_rdata[15]_i_2_n_0\,
      capture_rx_next => capture_rx_next,
      cs_n => cs_n,
      done => done,
      done_latched => done_latched,
      miso => miso,
      mosi => mosi,
      p_5_in(0) => p_5_in(1),
      \rx_data_latched_reg[15]\(15) => \rx_data_latched_reg_n_0_[15]\,
      \rx_data_latched_reg[15]\(14) => \rx_data_latched_reg_n_0_[14]\,
      \rx_data_latched_reg[15]\(13) => \rx_data_latched_reg_n_0_[13]\,
      \rx_data_latched_reg[15]\(12) => \rx_data_latched_reg_n_0_[12]\,
      \rx_data_latched_reg[15]\(11) => \rx_data_latched_reg_n_0_[11]\,
      \rx_data_latched_reg[15]\(10) => \rx_data_latched_reg_n_0_[10]\,
      \rx_data_latched_reg[15]\(9) => \rx_data_latched_reg_n_0_[9]\,
      \rx_data_latched_reg[15]\(8) => \rx_data_latched_reg_n_0_[8]\,
      \rx_data_latched_reg[15]\(7) => \rx_data_latched_reg_n_0_[7]\,
      \rx_data_latched_reg[15]\(6) => \rx_data_latched_reg_n_0_[6]\,
      \rx_data_latched_reg[15]\(5) => \rx_data_latched_reg_n_0_[5]\,
      \rx_data_latched_reg[15]\(4) => \rx_data_latched_reg_n_0_[4]\,
      \rx_data_latched_reg[15]\(3) => \rx_data_latched_reg_n_0_[3]\,
      \rx_data_latched_reg[15]\(2) => \rx_data_latched_reg_n_0_[2]\,
      \rx_data_latched_reg[15]\(1) => \rx_data_latched_reg_n_0_[1]\,
      \rx_data_latched_reg[15]\(0) => \rx_data_latched_reg_n_0_[0]\,
      \rx_data_reg[0]\ => sw_rst_reg_n_0,
      \rx_data_reg[15]\(15 downto 0) => reg_data_out(15 downto 0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      sclk => sclk,
      start => start
    );
start_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000400000"
    )
        port map (
      I0 => p_0_in_0(2),
      I1 => s00_axi_wstrb(0),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => s00_axi_wdata(0),
      I5 => sw_rst_i_2_n_0,
      O => start_i_1_n_0
    );
start_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => start_i_1_n_0,
      Q => start,
      R => '0'
    );
sw_rst_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000010000000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => p_0_in_0(2),
      I2 => p_0_in_0(0),
      I3 => s00_axi_wstrb(0),
      I4 => s00_axi_wdata(0),
      I5 => sw_rst_i_2_n_0,
      O => sw_rst_i_1_n_0
    );
sw_rst_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => s00_axi_aresetn,
      I1 => \^s_axi_wready\,
      I2 => \^s_axi_awready\,
      I3 => s00_axi_wvalid,
      I4 => s00_axi_awvalid,
      O => sw_rst_i_2_n_0
    );
sw_rst_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => sw_rst_i_1_n_0,
      Q => sw_rst_reg_n_0,
      R => '0'
    );
\tx_data[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => \clk_div[7]_i_2_n_0\,
      I1 => p_0_in_0(2),
      I2 => s00_axi_wstrb(1),
      I3 => p_0_in_0(0),
      I4 => p_0_in_0(1),
      O => p_1_in(15)
    );
\tx_data[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => \clk_div[7]_i_2_n_0\,
      I1 => p_0_in_0(2),
      I2 => s00_axi_wstrb(0),
      I3 => p_0_in_0(0),
      I4 => p_0_in_0(1),
      O => p_1_in(7)
    );
\tx_data_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(0),
      Q => tx_data(0),
      R => p_0_in
    );
\tx_data_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(10),
      Q => tx_data(10),
      R => p_0_in
    );
\tx_data_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(11),
      Q => tx_data(11),
      R => p_0_in
    );
\tx_data_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(12),
      Q => tx_data(12),
      R => p_0_in
    );
\tx_data_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(13),
      Q => tx_data(13),
      R => p_0_in
    );
\tx_data_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(14),
      Q => tx_data(14),
      R => p_0_in
    );
\tx_data_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(15),
      Q => tx_data(15),
      R => p_0_in
    );
\tx_data_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(1),
      Q => tx_data(1),
      R => p_0_in
    );
\tx_data_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(2),
      Q => tx_data(2),
      R => p_0_in
    );
\tx_data_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(3),
      Q => tx_data(3),
      R => p_0_in
    );
\tx_data_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(4),
      Q => tx_data(4),
      R => p_0_in
    );
\tx_data_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(5),
      Q => tx_data(5),
      R => p_0_in
    );
\tx_data_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(6),
      Q => tx_data(6),
      R => p_0_in
    );
\tx_data_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(7),
      Q => tx_data(7),
      R => p_0_in
    );
\tx_data_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(8),
      Q => tx_data(8),
      R => p_0_in
    );
\tx_data_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(9),
      Q => tx_data(9),
      R => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_controller_v1_0 is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    sclk : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    mosi : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    miso : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_controller_v1_0 : entity is "spi_controller_v1_0";
end design_1_spi_controller_0_0_spi_controller_v1_0;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_controller_v1_0 is
begin
spi_controller_v1_0_S00_AXI_inst: entity work.design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI
     port map (
      S_AXI_ARREADY => S_AXI_ARREADY,
      S_AXI_AWREADY => S_AXI_AWREADY,
      S_AXI_WREADY => S_AXI_WREADY,
      cs_n => cs_n,
      miso => miso,
      mosi => mosi,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(2 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(2 downto 0),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(16 downto 0) => s00_axi_rdata(16 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(15 downto 0) => s00_axi_wdata(15 downto 0),
      s00_axi_wstrb(1 downto 0) => s00_axi_wstrb(1 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0 is
  port (
    sclk : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    mosi : out STD_LOGIC;
    miso : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_spi_controller_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_spi_controller_0_0 : entity is "design_1_spi_controller_0_0,spi_controller_v1_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_spi_controller_0_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_spi_controller_0_0 : entity is "spi_controller_v1_0,Vivado 2023.1";
end design_1_spi_controller_0_0;

architecture STRUCTURE of design_1_spi_controller_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^s00_axi_rdata\ : STD_LOGIC_VECTOR ( 28 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of s00_axi_aclk : signal is "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXI_RST RST";
  attribute X_INTERFACE_PARAMETER of s00_axi_aresetn : signal is "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute X_INTERFACE_INFO of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute X_INTERFACE_INFO of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute X_INTERFACE_INFO of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute X_INTERFACE_INFO of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute X_INTERFACE_INFO of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute X_INTERFACE_INFO of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute X_INTERFACE_PARAMETER of s00_axi_rready : signal is "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 8, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute X_INTERFACE_INFO of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute X_INTERFACE_INFO of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute X_INTERFACE_INFO of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute X_INTERFACE_INFO of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute X_INTERFACE_INFO of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute X_INTERFACE_INFO of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute X_INTERFACE_INFO of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute X_INTERFACE_INFO of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute X_INTERFACE_INFO of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute X_INTERFACE_INFO of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute X_INTERFACE_INFO of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
begin
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rdata(31) <= \<const0>\;
  s00_axi_rdata(30) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(29) <= \<const0>\;
  s00_axi_rdata(28) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(27) <= \<const0>\;
  s00_axi_rdata(26) <= \<const0>\;
  s00_axi_rdata(25) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(24) <= \<const0>\;
  s00_axi_rdata(23) <= \<const0>\;
  s00_axi_rdata(22) <= \<const0>\;
  s00_axi_rdata(21) <= \<const0>\;
  s00_axi_rdata(20) <= \<const0>\;
  s00_axi_rdata(19) <= \<const0>\;
  s00_axi_rdata(18) <= \<const0>\;
  s00_axi_rdata(17) <= \<const0>\;
  s00_axi_rdata(16) <= \<const0>\;
  s00_axi_rdata(15 downto 0) <= \^s00_axi_rdata\(15 downto 0);
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.design_1_spi_controller_0_0_spi_controller_v1_0
     port map (
      S_AXI_ARREADY => s00_axi_arready,
      S_AXI_AWREADY => s00_axi_awready,
      S_AXI_WREADY => s00_axi_wready,
      cs_n => cs_n,
      miso => miso,
      mosi => mosi,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(4 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(4 downto 2),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(16) => \^s00_axi_rdata\(28),
      s00_axi_rdata(15 downto 0) => \^s00_axi_rdata\(15 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(15 downto 0) => s00_axi_wdata(15 downto 0),
      s00_axi_wstrb(1 downto 0) => s00_axi_wstrb(1 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk
    );
end STRUCTURE;
