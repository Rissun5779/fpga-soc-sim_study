-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Sun Dec 13 19:02:47 2026
-- Host        : rissun57-HP-EliteBook-840-G2 running 64-bit Ubuntu 24.04.4 LTS
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_0_hls_inst_0_sim_netlist.vhdl
-- Design      : bd_0_hls_inst_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_hls_comp1 is
  port (
    A : in STD_LOGIC_VECTOR ( 0 to 0 );
    B : in STD_LOGIC_VECTOR ( 0 to 0 );
    Gt : out STD_LOGIC_VECTOR ( 0 to 0 );
    Eq : out STD_LOGIC_VECTOR ( 0 to 0 );
    Ls : out STD_LOGIC_VECTOR ( 0 to 0 );
    ap_rst : in STD_LOGIC
  );
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_hls_comp1 : entity is "yes";
  attribute hls_module : string;
  attribute hls_module of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_hls_comp1 : entity is "yes";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_hls_comp1;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_hls_comp1 is
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \Eq[0]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \Gt[0]_INST_0\ : label is "soft_lutpair0";
begin
\Eq[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => A(0),
      I1 => B(0),
      O => Eq(0)
    );
\Gt[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => A(0),
      I1 => B(0),
      O => Gt(0)
    );
\Ls[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => B(0),
      I1 => A(0),
      O => Ls(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    A : in STD_LOGIC_VECTOR ( 0 to 0 );
    B : in STD_LOGIC_VECTOR ( 0 to 0 );
    Gt : out STD_LOGIC_VECTOR ( 0 to 0 );
    Eq : out STD_LOGIC_VECTOR ( 0 to 0 );
    Ls : out STD_LOGIC_VECTOR ( 0 to 0 );
    ap_rst : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "bd_0_hls_inst_0,hls_comp1,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "HLS";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "hls_comp1,Vivado 2026.1";
  attribute hls_module : string;
  attribute hls_module of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute DowngradeIPIdentifiedWarnings of inst : label is "yes";
  attribute SDX_KERNEL : string;
  attribute SDX_KERNEL of inst : label is "true";
  attribute SDX_KERNEL_SYNTH_INST : string;
  attribute SDX_KERNEL_SYNTH_INST of inst : label is "inst";
  attribute SDX_KERNEL_TYPE : string;
  attribute SDX_KERNEL_TYPE of inst : label is "hls";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of ap_rst : signal is "xilinx.com:signal:reset:1.0 ap_rst RST";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of ap_rst : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of ap_rst : signal is "XIL_INTERFACENAME ap_rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of A : signal is "xilinx.com:signal:data:1.0 A DATA";
  attribute X_INTERFACE_MODE of A : signal is "slave";
  attribute X_INTERFACE_PARAMETER of A : signal is "XIL_INTERFACENAME A, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of B : signal is "xilinx.com:signal:data:1.0 B DATA";
  attribute X_INTERFACE_MODE of B : signal is "slave";
  attribute X_INTERFACE_PARAMETER of B : signal is "XIL_INTERFACENAME B, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of Eq : signal is "xilinx.com:signal:data:1.0 Eq DATA";
  attribute X_INTERFACE_MODE of Eq : signal is "master";
  attribute X_INTERFACE_PARAMETER of Eq : signal is "XIL_INTERFACENAME Eq, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of Gt : signal is "xilinx.com:signal:data:1.0 Gt DATA";
  attribute X_INTERFACE_MODE of Gt : signal is "master";
  attribute X_INTERFACE_PARAMETER of Gt : signal is "XIL_INTERFACENAME Gt, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of Ls : signal is "xilinx.com:signal:data:1.0 Ls DATA";
  attribute X_INTERFACE_MODE of Ls : signal is "master";
  attribute X_INTERFACE_PARAMETER of Ls : signal is "XIL_INTERFACENAME Ls, LAYERED_METADATA undef";
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_hls_comp1
     port map (
      A(0) => A(0),
      B(0) => B(0),
      Eq(0) => Eq(0),
      Gt(0) => Gt(0),
      Ls(0) => Ls(0),
      ap_rst => '0'
    );
end STRUCTURE;
