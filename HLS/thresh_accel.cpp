#include <ap_int.h>

// 使用 ap_uint<1> 精準定義 1-bit 硬體訊號，並用參考 (&) 作為輸出腳位
void hls_comp1(ap_uint<1> A, ap_uint<1> B,
               ap_uint<1> &Gt, ap_uint<1> &Eq, ap_uint<1> &Ls) {

    // 告訴 HLS 這是一個純組合邏輯模組，不要產生 ap_clk、ap_rst、ap_start 等控制腳位
    #pragma HLS INTERFACE ap_ctrl_none port=return
    #pragma HLS INTERFACE ap_none port=A
    #pragma HLS INTERFACE ap_none port=B
    #pragma HLS INTERFACE ap_none port=Gt
    #pragma HLS INTERFACE ap_none port=Eq
    #pragma HLS INTERFACE ap_none port=Ls

    Gt = (A > B)  ? 1 : 0;
    Eq = (A == B) ? 1 : 0;
    Ls = (A < B)  ? 1 : 0;
}
