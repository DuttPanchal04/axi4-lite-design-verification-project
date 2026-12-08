# 🔬 AXI4-Lite Design Verification using SystemVerilog & UVM

[![SystemVerilog](https://img.shields.io/badge/Language-SystemVerilog-blue)](https://www.accellera.org/downloads/standards/systemverilog) [![UVM](https://img.shields.io/badge/Verification-UVM%201.2-orange)](https://www.accellera.org/downloads/standards/uvm)

A hands-on **AMBA AXI4-Lite RTL verification project** using **SystemVerilog, UVM, assertions, a scoreboard, and functional coverage**. The repository contains an existing 32-bit AXI4-Lite master/slave design and a UVM testbench for register read/write verification.

> **Scope:** verification of the supplied RTL; this is not a new AXI IP implementation or a complete AMBA protocol compliance suite.

## 📌 Contents
- [Project overview](#-project-overview)
- [AXI4-Lite in brief](#-axi4-lite-in-brief)
- [Verification environment](#-verification-environment)
- [Repository structure](#-repository-structure)
- [Requirements](#-requirements)
- [Vivado setup and simulation](#️-setup-and-run-with-vivado-xsim)
- [Test scenarios](#-test-scenarios)
- [Assertions](#️-assertions)
- [Final verification results](#-final-verification-results)
- [Waveforms](#-waveform-gallery)
- [Limitations](#️-known-limitations-and-notes)
- [Credits](#-credits-and-rtl-attribution)

## 🎯 Project overview

AXI4-Lite is commonly used for low-bandwidth memory-mapped control/status registers in SoCs and peripherals. This project verifies a 32-bit master connected to a 32-bit slave containing 32 registers.

### Objectives
1. Understand the five AXI4-Lite channels and VALID/READY handshakes.
2. Build a reusable UVM testbench around an existing RTL design.
3. Exercise basic, boundary, data-pattern, random, and repeated register accesses.
4. Detect read-data mismatches using a reference scoreboard.
5. Check selected protocol stability rules with SVA.
6. Collect functional coverage and simulator-supported code coverage.

## 🔎 AXI4-Lite in brief

AXI4-Lite is a simplified, memory-mapped subset of AMBA AXI. It supports **single-beat transfers only**; unlike full AXI4, it does not use burst-length, burst-size, or burst-type controls. It is commonly used for control/status register interfaces.

| Channel | Direction | Purpose |
|---|---|---|
| AW – Write Address | Master → Slave | Carries the write address |
| W – Write Data | Master → Slave | Carries write data and byte strobes |
| B – Write Response | Slave → Master | Reports write completion/status |
| AR – Read Address | Master → Slave | Carries the read address |
| R – Read Data | Slave → Master | Returns read data and response |

A transfer is accepted when **VALID and READY are both high on the active clock edge**. The channels are logically independent in AXI4-Lite. The supplied RTL handles AW and W together in its write path, and the monitor is tailored to that implementation.

### DUT configuration

| Parameter | Value |
|---|---:|
| Address width | 32 bits |
| Data width | 32 bits |
| Register count | 32 |
| Register addresses exercised | 0–31 |
| Write strobe | 4 bits |
| Testbench clock | 10 ns period |
| Reset | Active-low ARESETN |

## 🧱 Verification environment

**SystemVerilog** adds verification-oriented features such as classes, constrained randomization, interfaces, covergroups, and assertions. **UVM (Universal Verification Methodology)** is a reusable class-based methodology for organizing SystemVerilog testbenches.

### UVM architecture

~~~text
                 +--------------------+
                 |      UVM Test      |
                 |  selects a sequence|
                 +---------+----------+
                           |
                           v
                 +--------------------+
                 |     Sequencer      |
                 +---------+----------+
                           |
                           v
                 +--------------------+
                 |       Driver       |
                 | drives DUT inputs  |
                 +---------+----------+
                           |
                           v
       +------------------------------------------+
       |                 AXI4-Lite DUT             |
       |            Master <-----> Slave           |
       +----------------------+-------------------+
                              |
                              v
                    +------------------+
                    |      Monitor     |
                    | observes channel |
                    | handshakes       |
                    +--------+---------+
                             |
                  +----------+-----------+
                  |                      |
                  v                      v
          +---------------+      +---------------+
          |  Scoreboard   |      |   Coverage    |
          | read checking |      | covergroup    |
          +---------------+      +---------------+
~~~

### UVM components

| Component | Source file | Responsibility |
|---|---|---|
| Transaction | axi_transaction.sv | Operation, address, write data, and observed read data |
| Interface | axi4_lite_if.sv | AXI signals and SVA properties |
| Sequencer | axi_sequencer.sv | Supplies sequence items to the driver |
| Driver | axi_driver.sv | Drives requests and waits for responses |
| Monitor | axi_monitor.sv | Observes handshakes and publishes transactions |
| Agent | axi_agent.sv | Instantiates and connects sequencer, driver, and monitor |
| Scoreboard | axi_scoreboard.sv | Maintains a 32-register reference model and checks reads |
| Coverage | axi_coverage.sv | Samples operation, address, and their cross |
| Environment | axi_env.sv | Instantiates agent, scoreboard, and coverage |
| Sequences | axi_sequences.sv | Directed and randomized stimulus |
| Tests | axi_tests.sv | Runs individual sequences or the regression |

For writes, the monitor publishes the accepted address/data and the scoreboard updates its expected register model. For reads, the monitor captures the address and returned data; the scoreboard compares the value against its expected model and reports mismatches through UVM error reporting.

## 📁 Repository structure

```text
axi4-lite-design-verification-project/
├── design/
│   ├── axi4_lite_master.sv
│   ├── axi4_lite_slave.sv
│   ├── design.sv
│   └── README.md
├── testbench/
│   ├── axi4_lite_if.sv
│   ├── axi_transaction.sv
│   ├── axi_sequencer.sv
│   ├── axi_driver.sv
│   ├── axi_monitor.sv
│   ├── axi_agent.sv
│   ├── axi_scoreboard.sv
│   ├── axi_coverage.sv
│   ├── axi_env.sv
│   ├── axi_sequences.sv
│   ├── axi_tests.sv
│   ├── testbench.sv
│   └── README.md
├── sim/
│   ├── run.bash
│   ├── run.do
│   └── README.md
├── docs/
│   ├── 26014991011_DuttPanchal_Mini_Project_PPT.pdf
│   ├── 26014991011_DuttPanchal_Mini_Project_Report.pdf
│   ├── waveforms/
│   │   ├── all_registers_write_read.png
│   │   ├── data_overwrite_test.png
│   │   ├── random_test.png
│   │   ├── read_test.png
│   │   ├── reset_test.png
│   │   ├── write_read_test.png
│   │   └── write_test.png
│   └── README.md
├── results/
│   ├── code_coverage_report.png
│   ├── functional_coverage_reprt.png
│   └── README.md
├── .gitignore
└── README.md
```

The report and presentation are stored in `docs/`. Waveform captures are kept in `docs/waveforms/`; coverage evidence is kept in `results/`.
## 💻 Requirements

- AMD/Xilinx Vivado with XSim.
- A Vivado installation configured with a compatible **UVM 1.2** library.
- Windows or Linux supported by the installed Vivado release.
- Basic SystemVerilog and UVM knowledge.

> UVM support and simulator options vary by Vivado release and installation. Confirm that XSim can resolve both **uvm_pkg** and **uvm_macros.svh**. The proprietary simulator/UVM installation is not bundled here.

## ⚙️ Setup and run with Vivado (XSim)

### 1. Clone the repository

~~~bash
git clone https://github.com/DuttPanchal04/axi4-lite-design-verification-project.git
cd axi4-lite-design-verification-project
~~~

### 2. Create a Vivado project
1. Open Vivado and select **Create Project**.
2. Enter a project name and location.
3. Select **RTL Project**.
4. Choose an FPGA part/board available in your installation. This project is simulation-focused and does not require a particular board.

### 3. Add the design sources

Add **design/design.sv** under Design Sources and add the **design/** directory to the include search path. The wrapper includes the master and slave source files.

**Avoid duplicate module definitions:** if you add axi4_lite_master.sv and axi4_lite_slave.sv separately as compilation sources, do not also compile a wrapper that includes them unless you remove those include directives. Choose one source strategy.

### 4. Add the testbench

Add **testbench/testbench.sv** under Simulation Sources. It defines the top-level module **tb_top** and includes the interface, transaction, sequencer, driver, monitor, agent, scoreboard, coverage, environment, sequences, and tests.

Because the top-level file includes the other testbench files, avoid compiling those included files a second time as separate compilation units if Vivado treats them independently. Add **testbench/** to the include search path.

### 5. Configure SystemVerilog and UVM

1. Open **Project Settings → Simulation** and select **XSim**.
2. Ensure the testbench is compiled as SystemVerilog.
3. Configure the UVM library supplied/configured by your Vivado installation. This project uses UVM 1.2 classes and macros.
4. Add **design/** and **testbench/** to the include search paths if include statements are not resolved automatically.
5. Apply the settings.

If compilation reports that **uvm_pkg** or **uvm_macros.svh** cannot be found, resolve the UVM library/include setup before debugging the testbench. Exact library configuration depends on the installed Vivado release.

### 6. Set the simulation top

In **Sources → Simulation Sources**, right-click **tb_top** and choose **Set as Top**. Confirm the hierarchy contains tb_top and the DUT wrapper axi4_lite_top.

### 7. Run behavioral simulation

1. Select **Run Simulation → Run Behavioral Simulation**.
2. Wait for compile, elaborate, and simulation phases to finish.
3. Inspect the Tcl console and logs for UVM errors/fatals, scoreboard mismatches, and assertion failures.
4. The testbench requests a VCD file named **waveform.vcd** using $dumpfile/$dumpvars; availability depends on simulator support. You can also inspect signals in Vivado's native Wave window.
5. Add relevant signals, run the test to completion, and save screenshots in **docs/waveforms/**.

**A successful compile is not a passing verification run.** Review the UVM report summary and confirm there are no scoreboard mismatches or assertion failures before marking a test PASS.

### 8. Select a test

The current default in **testbench/testbench.sv** is:

~~~systemverilog
run_test("axi_regression_test");
~~~

To run one test, change the test name to a registered test below, or use a simulator-supported UVM test-name plusarg. Example:

~~~systemverilog
run_test("axi_write_test");
~~~

Recompile/elaborate if required by the selected Vivado flow, then run behavioral simulation again.

## 🧪 Test scenarios

The following test classes are implemented in **testbench/axi_tests.sv**:

| Test name | Scenario |
|---|---|
| axi_write_test | One write to register address 4 |
| axi_read_test | One read from register address 4 |
| axi_write_read_test | Writes a value and reads the same register |
| axi_all_registers_test | Writes then reads all 32 register addresses |
| axi_overwrite_test | Writes multiple values to one register, then reads it |
| axi_data_patterns_test | Zero, all-ones, alternating, walking-1, and walking-0 patterns |
| axi_boundary_test | Lowest/highest tested addresses: 0 and 31 |
| axi_random_test | 100 randomized read/write transactions |
| axi_mixed_access_test | Interleaved reads and writes across multiple registers |
| axi_reset_values_test | Reads all registers after the initial testbench reset |
| axi_repeated_access_test | Ten write/read repetitions to register 7 |
| axi_regression_test | Runs the 11 sequences above sequentially |

The standalone **axi_read_test** reads address 4 without first writing it in that test. For meaningful readback checking, use **axi_write_read_test** or a test that initializes the register first.

## 🛡️ Assertions

Four concurrent SVA properties are defined in **testbench/axi4_lite_if.sv**. They are disabled during reset using disable iff (!ARESETN).

| Property | Check |
|---|---|
| p_aw_stable | AWVALID held while AWREADY is low implies AWVALID and AWADDR remain stable on the next sampled cycle |
| p_w_stable | WVALID held while WREADY is low implies WVALID and WDATA remain stable |
| p_ar_stable | ARVALID held while ARREADY is low implies ARVALID and ARADDR remain stable |
| p_r_stable | RVALID held while RREADY is low implies RVALID and RDATA remain stable |

These are selected stability checks, not an exhaustive AXI4-Lite assertion suite. Passing these assertions does not prove complete protocol compliance. Check simulator output for failures; the presence of properties in source code is not proof that they passed.

## 📊 Final verification results

The submitted mini-project report and presentation record a completed Vivado XSim verification run. **All 11 planned UVM testcases are reported as PASS: 11 passed, 0 failed, and 0 skipped.** The regression exercises basic read/write operations, all 32 register locations, overwrite behavior, data patterns, boundary addresses, randomized and mixed accesses, reset values, and repeated accesses. The UVM scoreboard is used for expected-versus-observed read-data checking.

### Test results

| Test name | Scenario | Reported status |
|---|---|---|
| axi_write_test | Basic write transaction | **PASS** |
| axi_read_test | Basic read transaction | **PASS** |
| axi_write_read_test | Write followed by readback | **PASS** |
| axi_all_registers_test | Access all 32 register locations | **PASS** |
| axi_overwrite_test | Overwrite stored register data | **PASS** |
| axi_data_patterns_test | Zero, all-ones, alternating, and walking patterns | **PASS** |
| axi_boundary_test | Lowest and highest tested addresses | **PASS** |
| axi_random_test | Randomized read/write transactions | **PASS** |
| axi_mixed_access_test | Mixed read/write operations | **PASS** |
| axi_reset_values_test | Register values following reset | **PASS** |
| axi_repeated_access_test | Repeated accesses to selected registers | **PASS** |

**Regression summary:** 11 executed · 11 passed · 0 failed · 0 skipped.

### Functional coverage

The **axi_cg** covergroup in **testbench/axi_coverage.sv** samples read/write operation type, address bins for register locations 0–31, and the operation/address cross.

<badge color="success">66.6667% reported</badge>

![Functional coverage report](results/functional_coverage_reprt.png)

This is the total group coverage score shown in the submitted Vivado XSim coverage evidence. **Coverage database scope note:** the detailed project report states that the functional coverage report database displayed one test. The presentation describes coverage collection during the final regression, but the report does not establish that per-test databases were merged. Therefore, this README records the measured 66.6667% score without calling it a verified merged 11-test aggregate.

### RTL code coverage

The submitted Vivado Simulator coverage report (version 2024.2.0) records:

![RTL code coverage report](results/code_coverage_report.png)

| Metric | Reported score |
|---|---:|
| Statement coverage | **83.7386%** |
| Branch coverage | **37.6190%** |
| Condition coverage | **64.4444%** |
| Toggle coverage | **11.8500%** |

The results show stronger statement coverage than branch and toggle coverage. Additional targeted tests could improve decision-outcome and signal-transition coverage. Coverage percentages are evidence of exercised behavior, not proof that the design is bug-free.

### Result provenance

These results are transcribed from the submitted mini-project report (Chapter 7, pages 21–27) and presentation (slides 16–24). The exact final regression Tcl command/coverage merge procedure is not included in the report; no command is invented here. Store original logs and exported HTML reports in **results/** when available.

The earlier partial-run figures (18.2292% functional and 50.3987% statement coverage) are superseded by the final results above and are intentionally not presented as project outcomes.

## 🌊 Waveform gallery

The following screenshots are committed in the repository. Waveform images are stored in [docs/waveforms/](docs/waveforms/); coverage screenshots are stored separately in [results/](results/).

### 1. AXI4-Lite write transaction
![Write transaction waveform](docs/waveforms/write_test.png)

### 2. AXI4-Lite read transaction
![Read transaction waveform](docs/waveforms/read_test.png)

### 3. Write and read transaction
![Write/read waveform](docs/waveforms/write_read_test.png)

### 4. All-register write/read test
![All-register access waveform](docs/waveforms/all_registers_write_read.png)

### 5. Overwrite test
![Overwrite waveform](docs/waveforms/data_overwrite_test.png)

### 6. Randomized test
![Random test waveform](docs/waveforms/random_test.png)

### 7. Reset test
![Reset waveform](docs/waveforms/reset_test.png)

## ⚠️ Known limitations and notes

- The monitor is tailored to this RTL: it recognizes write transactions when AW and W handshakes occur together.
- The assertions cover four VALID/READY stability cases only.
- Functional coverage models operation type, register address, and their cross. It does not cover every response, strobe, wait-state, or reset scenario.
- The scoreboard checks register readback against its expected-memory model; it is not a complete AXI protocol checker.
- The repository includes **sim/run.bash** and **sim/run.do**, but they are legacy/in-progress scripts and do not match the current source layout/top naming. They reference flat source filenames and tb_top.sv, whereas current sources are under design/ and testbench/, with the top in testbench/testbench.sv. The documented starting flow is Vivado GUI/XSim; update scripts for your simulator before use.
- The submitted report's functional coverage database lists one test; do not claim the 66.6667% score is a merged 11-test aggregate unless the merged database is independently confirmed.
- Do not compare coverage percentages from different simulators or compile/elaboration options as though they came from the same run.

## 🙌 Credits and RTL attribution

The original open-source AXI4-Lite master/slave RTL used as the DUT basis is credited to:

**[arhamhashmi01 – Axi4-lite](https://github.com/arhamhashmi01/Axi4-lite)**

All credit for the original RTL design belongs to the original author/repository. This project reuses that RTL as the design under test and focuses on the SystemVerilog/UVM verification environment. Please review the upstream repository's license and attribution requirements before redistributing or reusing the RTL.

## 📚 References
- [Arm AMBA AXI and ACE Protocol Specification](https://developer.arm.com/documentation/ihi0022/latest/)
- [Accellera UVM](https://www.accellera.org/downloads/standards/uvm)
- [AMD Vivado Design Suite](https://www.amd.com/en/products/software/adaptive-socs-and-fpgas/vivado.html)

## 👨‍💻 Author
**Dutt Panchal**

If this project helps you learn AXI4-Lite, SystemVerilog, or UVM, ⭐ the repository and share suggestions through GitHub Issues.
