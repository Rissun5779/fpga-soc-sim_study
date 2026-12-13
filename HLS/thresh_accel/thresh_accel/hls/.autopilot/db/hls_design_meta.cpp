#include "hls_design_meta.h"
const Port_Property HLS_Design_Meta::port_props[]={
	Port_Property("A", 1, hls_in, 0, "ap_none", "in_data", 1),
	Port_Property("B", 1, hls_in, 1, "ap_none", "in_data", 1),
	Port_Property("Gt", 1, hls_out, 2, "ap_none", "out_data", 1),
	Port_Property("Eq", 1, hls_out, 3, "ap_none", "out_data", 1),
	Port_Property("Ls", 1, hls_out, 4, "ap_none", "out_data", 1),
	Port_Property("ap_rst", 1, hls_in, -1, "", "", 1),
};
const char* HLS_Design_Meta::dut_name = "hls_comp1";
