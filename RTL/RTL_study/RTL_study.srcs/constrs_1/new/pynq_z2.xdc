## 輸入 A, B 綁定到 PYNQ-Z2 的兩個指撥開關 (SW0, SW1)
set_property -dict { PACKAGE_PIN M20 IOSTANDARD LVCMOS33 } [get_ports { A }];
set_property -dict { PACKAGE_PIN M19 IOSTANDARD LVCMOS33 } [get_ports { B }];

## 輸出 Gt, Eq, Ls 綁定到 PYNQ-Z2 的三顆綠色 LED (LD0, LD1, LD2)
set_property -dict { PACKAGE_PIN R14 IOSTANDARD LVCMOS33 } [get_ports { Gt }];
set_property -dict { PACKAGE_PIN P14 IOSTANDARD LVCMOS33 } [get_ports { Eq }];
set_property -dict { PACKAGE_PIN N16 IOSTANDARD LVCMOS33 } [get_ports { Ls }];
