-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Sun Dec 13 19:02:45 2026
-- Host        : rissun57-HP-EliteBook-840-G2 running 64-bit Ubuntu 24.04.4 LTS
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_0_hls_inst_0_stub.vhdl
-- Design      : bd_0_hls_inst_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    A : in STD_LOGIC_VECTOR ( 0 to 0 );
    B : in STD_LOGIC_VECTOR ( 0 to 0 );
    Gt : out STD_LOGIC_VECTOR ( 0 to 0 );
    Eq : out STD_LOGIC_VECTOR ( 0 to 0 );
    Ls : out STD_LOGIC_VECTOR ( 0 to 0 );
    ap_rst : in STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "bd_0_hls_inst_0,hls_comp1,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "bd_0_hls_inst_0,hls_comp1,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=hls,x_ipName=hls_comp1,x_ipVersion=1.0,x_ipCoreRevision=2114915577,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "HLS";
  attribute hls_module : string;
  attribute hls_module of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "A[0:0],B[0:0],Gt[0:0],Eq[0:0],Ls[0:0],ap_rst";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of A : signal is "xilinx.com:signal:data:1.0 A DATA";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of A : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of A : signal is "XIL_INTERFACENAME A, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of B : signal is "xilinx.com:signal:data:1.0 B DATA";
  attribute X_INTERFACE_MODE of B : signal is "slave";
  attribute X_INTERFACE_PARAMETER of B : signal is "XIL_INTERFACENAME B, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of Gt : signal is "xilinx.com:signal:data:1.0 Gt DATA";
  attribute X_INTERFACE_MODE of Gt : signal is "master";
  attribute X_INTERFACE_PARAMETER of Gt : signal is "XIL_INTERFACENAME Gt, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of Eq : signal is "xilinx.com:signal:data:1.0 Eq DATA";
  attribute X_INTERFACE_MODE of Eq : signal is "master";
  attribute X_INTERFACE_PARAMETER of Eq : signal is "XIL_INTERFACENAME Eq, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of Ls : signal is "xilinx.com:signal:data:1.0 Ls DATA";
  attribute X_INTERFACE_MODE of Ls : signal is "master";
  attribute X_INTERFACE_PARAMETER of Ls : signal is "XIL_INTERFACENAME Ls, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of ap_rst : signal is "xilinx.com:signal:reset:1.0 ap_rst RST";
  attribute X_INTERFACE_MODE of ap_rst : signal is "slave";
  attribute X_INTERFACE_PARAMETER of ap_rst : signal is "XIL_INTERFACENAME ap_rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "hls_comp1,Vivado 2026.1";
begin
end;
