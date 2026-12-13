#include <iostream>
#include "VCompratorN.h"
#include "verilated.h"
#include "verilated_vcd_c.h"

int main(int argc, char** argv){
    Verilated::commandArgs(argc, argv);
    Verilated::traceEverOn(true);
    
    VCompratorN* dut = new VCompratorN;
    VerilatedVcdC* tfp = new VerilatedVcdC;
    
    dut->trace(tfp, 99);
    uint64_t sim_time = 0;
    tfp->open("dump.vcd");

    std::cout<<"Testing ComparatorN..."<<std::endl;
    for (int A = 0; A<=3;++A){
        for (int B = 0; B<=3;++B){
            dut->A = A;
            dut->B = B;
            dut->eval();
            tfp->dump(sim_time);

            sim_time += 10;
            std::cout << "A: " << (int)dut->A
                        << " B: " << (int)dut->B
                        << " Gt: " << (int)dut->Gt
                        << " Eq: " << (int)dut->Eq
                        << " Ls: " << (int)dut->Ls << std::endl;
        }
    }   

    tfp->dump(sim_time);
    delete dut;
    tfp->close();
    delete tfp;
    return 0;
}