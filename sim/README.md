# ⚙️ Simulation setup

The documented primary flow is **Vivado XSim**. Follow the step-by-step instructions in the [root README](../README.md).

## Existing scripts
- run.bash is a Synopsys VCS-oriented script.
- run.do is an Aldec Riviera-PRO-style Tcl script.

**Important:** these scripts are legacy/in-progress and do not match the current repository layout exactly. They reference flat source filenames and tb_top.sv, while current sources are under design/ and testbench/, with testbench/testbench.sv defining tb_top. They also select axi_all_registers_test, while the testbench default is axi_regression_test.

Do not assume either script runs unchanged. Update source paths, top-level naming, simulator-specific UVM library options, and coverage commands for the exact simulator installation before using them.

## Output organization
- ../results/ — reviewed test logs and coverage summaries
- ../docs/waveforms/ — waveform screenshots
