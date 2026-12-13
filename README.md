# open-fpga-soc-sim

A hardware-free FPGA & SoC development workflow built on **Ubuntu**, integrating RTL design, **Verilator** C++ co-simulation, **Vitis HLS** hardware acceleration, and synthesis/implementation verification.

## 🎯 Project Objectives
- **Boardless Hardware Verification:** Simulate real-world FPGA peripherals (UART, LEDs, VGA/Display) using Verilator and C++/SDL2 on Linux.
- **Full-Stack Hardware Flow:** Bridge the gap between high-level C++ algorithms (HLS), low-level RTL (Verilog), and physical timing/routing analysis.
- **SoC Bus Integration:** Practice industry-standard interfaces including AXI4-Lite and AXI4-Stream.

## 🏗️ Repository Architecture

```text
open-fpga-soc-sim/
├── 01_rtl_peripherals/       # Synthesizable Verilog modules (UART, Timer, FSM) & Vivado XDC
├── 02_verilator_virt_board/  # C++ testbenches, Linux pty UART bridge, and SDL2 virtual UI
├── 03_hls_hw_accelerators/   # C++ Vitis HLS kernels (Image filtering / DSP) with AXI interfaces
├── 04_timing_and_apr/        # Vivado timing closure reports & OpenLane ASIC APR experiments
└── docs/                     # Architecture diagrams, waveforms, and simulation screenshots
```

## 🛠️ Tech Stack & Environment
- **OS:** Ubuntu Linux
- **HDL & Simulation:** Verilog / SystemVerilog, Verilator, GTKWave
- **Virtual Peripherals:** C++17, SDL2, Linux Pseudo-Terminal (`pty`)
- **Synthesis & HLS:** AMD Vivado ML Standard, Vitis HLS
- **Physical Design (Optional):** OpenLane / OpenROAD

## 🚀 Roadmap & Milestones
- [ ] **Phase 1 (RTL & Bitstream):** Implement baud-rate configurable UART TX/RX and generate timing-clean bitstream in Vivado.
- [ ] **Phase 2 (Virtual SoC):** Build C++ Verilator wrapper with SDL2 visual feedback and `pty` serial communication with Python.
- [ ] **Phase 3 (HLS Acceleration):** Design an AXI4-Stream image/data accelerator in Vitis HLS and benchmark latency vs. resource utilization.
- [ ] **Phase 4 (Timing & APR):** Perform timing closure analysis in Vivado and run RTL-to-GDSII flow via OpenLane.
