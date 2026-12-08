# 🧪 SystemVerilog & UVM Testbench

This folder contains the SystemVerilog/UVM verification environment for the AXI4-Lite DUT.

## File guide

| File | Purpose |
|---|---|
| axi4_lite_if.sv | AXI signals, virtual interface connection, and four SVA properties |
| axi_transaction.sv | UVM sequence item: operation, address, write data, and read data |
| axi_sequencer.sv | Sends sequence items to the driver |
| axi_driver.sv | Drives read/write requests and waits for response handshakes |
| axi_monitor.sv | Observes accepted read/write transfers and publishes transactions |
| axi_agent.sv | Builds and connects sequencer, driver, and monitor |
| axi_scoreboard.sv | Reference model for 32 registers; checks read data |
| axi_coverage.sv | Functional covergroup for operation, address, and operation/address cross |
| axi_env.sv | Instantiates agent, scoreboard, and coverage subscriber |
| axi_sequences.sv | Base helpers, 11 directed/random sequences, and regression sequence |
| axi_tests.sv | 11 individual UVM tests and axi_regression_test |
| testbench.sv | Top module tb_top, clock/reset generation, DUT hookup, and run_test() |

## UVM flow

The test creates the environment and starts a sequence on the sequencer. The driver receives each transaction and drives the DUT inputs. The monitor observes channel handshakes and sends transactions through its analysis port to both the scoreboard and coverage subscriber.

## Test names
- axi_write_test
- axi_read_test
- axi_write_read_test
- axi_all_registers_test
- axi_overwrite_test
- axi_data_patterns_test
- axi_boundary_test
- axi_random_test
- axi_mixed_access_test
- axi_reset_values_test
- axi_repeated_access_test
- axi_regression_test (runs the 11 sequences sequentially)

**Reported testcase outcome:** the submitted project report and presentation record all 11 individual testcases as PASS (11 passed, 0 failed, 0 skipped). The final coverage measurements are documented in [results/README.md](../results/README.md).

See the [root README](../README.md) for scenario details and Vivado setup.

## Compile/top-level notes
- Add testbench.sv as the simulation source and set tb_top as simulation top.
- testbench.sv imports uvm_pkg, includes uvm_macros.svh, and includes the other testbench files. Avoid compiling included files a second time as separate compilation units.
- Configure a compatible UVM 1.2 library in the simulator.
- The interface SVA can be disabled for diagnosis with the DISABLE_SVA macro if supported by the simulator. Do not disable assertions to conceal a real failure in a final run.

## Scope and limitations

The monitor is tailored to the supplied RTL's write behaviour: it recognizes AW and W handshakes together. The assertions check selected stability rules, not the complete AXI protocol. The scoreboard verifies register readback against its expected-memory model.
