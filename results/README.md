# 📊 Final verification results

This folder contains the final coverage evidence and a summary of the results documented in the submitted mini-project report and presentation.

## Regression summary

The report and presentation record all 11 planned UVM testcases as passing.

| Testcase | Verification focus | Status |
|---|---|---|
| `axi_write_test` | Basic write transaction | **PASS** |
| `axi_read_test` | Basic read transaction | **PASS** |
| `axi_write_read_test` | Write and readback consistency | **PASS** |
| `axi_all_registers_test` | Access across all 32 register locations | **PASS** |
| `axi_overwrite_test` | Updating previously stored register data | **PASS** |
| `axi_data_patterns_test` | Zero, all-ones, alternating, walking-1 and walking-0 patterns | **PASS** |
| `axi_boundary_test` | Lowest and highest tested addresses (0 and 31) | **PASS** |
| `axi_random_test` | 100 randomized read/write transactions | **PASS** |
| `axi_mixed_access_test` | Mixed read/write operations | **PASS** |
| `axi_reset_values_test` | Register values following reset | **PASS** |
| `axi_repeated_access_test` | Repeated write/read accesses | **PASS** |

| Regression metric | Result |
|---|---:|
| Tests executed | **11** |
| Passed | **11** |
| Failed | **0** |
| Skipped | **0** |

**Overall reported regression status: 11/11 PASS.**

## Functional coverage

The `axi_cg` covergroup samples:
- Read/write operation type.
- Address bins for register locations 0–31.
- Cross coverage between operation type and address.

![Functional coverage report](functional_coverage_reprt.png)

| Metric | Reported result |
|---|---:|
| Total functional coverage | **66.6667%** |

**Coverage database scope:** The detailed report states that the displayed functional coverage database contains one test. The presentation describes coverage collection during the final regression, but the report does not establish that per-test databases were merged. Therefore, 66.6667% is recorded as the reported score, not as a verified merged aggregate across all 11 tests.

## RTL code coverage

The submitted Vivado Simulator coverage report (version **2024.2.0**) records:

![RTL code coverage report](code_coverage_report.png)

| Coverage metric | Reported result |
|---|---:|
| Statement coverage | **83.7386%** |
| Branch coverage | **37.6190%** |
| Condition coverage | **64.4444%** |
| Toggle coverage | **11.8500%** |

Statement coverage is higher than branch and toggle coverage. Additional directed tests could target uncovered decision outcomes and signal transitions. Coverage is a measure of exercised code, not proof that the design is bug-free.

## Simulation setup recorded in the report

- HDL: SystemVerilog
- Verification methodology: UVM
- Simulator: AMD/Xilinx Vivado Simulator (XSim)
- Coverage report version: Vivado Simulator Coverage Report 2024.2.0
- Testbench top: `tb_top`
- Waveform viewer: Vivado waveform viewer

## Source of reported results

The pass/fail matrix and numerical coverage values are transcribed from:
- [Mini-project report](../docs/26014991011_DuttPanchal_Mini_Project_Report.pdf), Chapter 7, pages 21–27.
- [Project presentation](../docs/26014991011_DuttPanchal_Mini_Project_PPT.pdf), slides 16–24.

The report does not provide the exact final regression Tcl command or coverage-database merge procedure. No command or merge step is assumed here.

## Evidence organization

- Waveform screenshots: [`docs/waveforms/`](../docs/waveforms/)
- Functional coverage screenshot: [`functional_coverage_reprt.png`](functional_coverage_reprt.png)
- Code coverage screenshot: [`code_coverage_report.png`](code_coverage_report.png)

Only coverage screenshots are kept in this directory; waveform screenshots are maintained in `docs/waveforms/` to avoid duplicate files.

## Potential coverage improvements

- Add independent AW/W channel timing and READY backpressure scenarios.
- Exercise response-channel stalls.
- Expand functional coverage for response types, strobe behavior, wait states, and transaction ordering.
- Merge per-test functional coverage databases and regenerate a verified aggregate score if required.
- Extend assertion-based checking beyond the four selected stability properties.
