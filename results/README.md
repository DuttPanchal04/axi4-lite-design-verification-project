# 📊 Verification results

This folder documents the final results reported for the AXI4-Lite SystemVerilog/UVM mini project.

## Final regression summary

The submitted mini-project report (Chapter 7, pages 21–22) and presentation (slides 16–18) report that all 11 UVM testcases completed successfully.

| Testcase | Verification focus | Reported status |
|---|---|---|
| axi_write_test | Basic write transaction | **PASS** |
| axi_read_test | Basic read transaction | **PASS** |
| axi_write_read_test | Write and readback consistency | **PASS** |
| axi_all_registers_test | Read/write across all 32 register locations | **PASS** |
| axi_overwrite_test | Updating previously stored data | **PASS** |
| axi_data_patterns_test | Zero, all-ones, and alternating/data patterns | **PASS** |
| axi_boundary_test | Lowest/highest supported test addresses | **PASS** |
| axi_random_test | Randomized read/write accesses | **PASS** |
| axi_mixed_access_test | Mixed read/write operations | **PASS** |
| axi_reset_values_test | Register values after reset | **PASS** |
| axi_repeated_access_test | Repeated access to selected registers | **PASS** |

| Regression metric | Result |
|---|---:|
| Tests executed | **11** |
| Passed | **11** |
| Failed | **0** |
| Skipped | **0** |

The presentation also records completion of RTL selection, UVM component integration, compilation/debugging, simulation, and scoreboard validation.

## Functional coverage

The `axi_cg` functional covergroup samples:
- Operation type: read or write.
- Address bins for the 32 register locations (0–31).
- Cross coverage between operation type and address.

| Metric | Result |
|---|---:|
| Total group coverage | **66.6667%** |
| Coverage group | `axi_cg` |

**Interpretation / scope:** The detailed report (pages 5 and 26–27) explicitly notes that the displayed functional coverage database contains one test. The presentation (slide 19) describes coverage collection during the final regression, but the report does not demonstrate a merged 11-test coverage database. The 66.6667% value is therefore recorded as the reported coverage result, without asserting that it is a merged aggregate of all 11 testcases.

## RTL code coverage

The submitted Vivado Simulator coverage report, identified as version **2024.2.0**, records:

| Coverage metric | Result |
|---|---:|
| Statement coverage | **83.7386%** |
| Branch coverage | **37.6190%** |
| Condition coverage | **64.4444%** |
| Toggle coverage | **11.8500%** |

Statement coverage is comparatively higher, while branch and toggle coverage leave room for improvement. Additional directed tests can target uncovered decision outcomes, independent channel timing, backpressure, and signal transitions.

## Verification setup recorded in the report

- HDL: SystemVerilog
- Methodology: UVM
- Simulator: AMD/Xilinx Vivado Simulator (XSim)
- Coverage report version: Vivado Simulator Coverage Report 2024.2.0
- Testbench top: `tb_top`
- Waveform viewer: Vivado waveform viewer

## Evidence and report locations

The numerical results and pass/fail matrix above are transcribed from:
- Mini-project report, Chapter 7, pages 21–27.
- Project presentation, slides 16–24.

The report leaves the exact final regression Tcl procedure and coverage merge command as an item to be inserted. This repository therefore does not invent a command or claim a particular merge operation.

Add the original exported HTML coverage reports, simulation logs, and waveform captures to this folder when available. Suggested structure:

```text
results/
├── README.md
├── regression/
│   ├── regression_summary.txt
│   └── per_test_logs/
├── functional_coverage/
│   └── xsim_functional_coverage_report/
└── code_coverage/
    └── xsim_code_coverage_report/
```

## Future coverage improvements

- Improve branch and toggle coverage with targeted stimulus.
- Add independent AW/W channel timing and READY backpressure scenarios.
- Exercise response-channel stalls.
- Expand functional coverage for response types, strobe behavior, wait states, and transaction ordering.
- Merge per-test functional coverage databases and regenerate the report if an aggregate regression score is required.
- Extend assertion-based protocol checking beyond the four selected stability properties.

