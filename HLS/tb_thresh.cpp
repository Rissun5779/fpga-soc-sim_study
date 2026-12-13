#include <iostream>
#include <ap_int.h>

void hls_comp1(ap_uint<1> A, ap_uint<1> B,
               ap_uint<1> &Gt, ap_uint<1> &Eq, ap_uint<1> &Ls);

int main() {
    ap_uint<1> Gt, Eq, Ls;

    std::cout << "A B | Gt Eq Ls\n--------------\n";
    for (int a = 0; a <= 1; a++) {
        for (int b = 0; b <= 1; b++) {
            hls_comp1(a, b, Gt, Eq, Ls);
            std::cout << a << " " << b << " |  "
                      << (int)Gt << "  "
                      << (int)Eq << "  "
                      << (int)Ls << "\n";
        }
    }
    return 0;
}
