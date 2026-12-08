# 🧩 Design RTL

This folder contains the **design under test (DUT)** for the AXI4-Lite verification project.

## Files

| File | Description |
|---|---|
| axi4_lite_master.sv | AXI4-Lite master state machine and channel control |
| axi4_lite_slave.sv | AXI4-Lite slave state machine and 32-entry register bank |
| design.sv | Top-level wrapper axi4_lite_top; instantiates and connects master and slave |

## DUT configuration
- Address width: 32 bits
- Data width: 32 bits
- Register bank: 32 × 32-bit registers
- Register addresses exercised: 0–31
- Active-low reset: ARESETN

The wrapper accepts read_s, write_s, address, and W_data, and connects the master and slave internally. The testbench observes AXI channel signals through its virtual interface.

## Add to Vivado
1. Add design.sv as a Design Source.
2. Add the design/ directory to the include search path because design.sv includes the master and slave source files.
3. Do not also compile the two included module files independently unless you remove the corresponding include directives from design.sv; otherwise duplicate module definitions may occur.
4. The simulation top is tb_top in testbench/testbench.sv, not axi4_lite_top.

## RTL source credit

The original AXI4-Lite master/slave RTL was taken from [arhamhashmi01/Axi4-lite](https://github.com/arhamhashmi01/Axi4-lite). Full credit for the original RTL design belongs to the original author. This repository uses it as the DUT for verification. Check the upstream repository's license before redistribution.
