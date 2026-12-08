# 📊 Verification results

Store reviewed simulation evidence in this folder.

Recommended contents:
- Per-test simulation logs.
- Regression summary with simulator/version, date, random seed, and selected test.
- Functional coverage export/report.
- Code coverage report (statement, branch, condition, toggle, FSM, as supported by the simulator).
- Assertion summary.

## Previously observed measurements

| Metric | Value | Run scope |
|---|---:|---|
| Functional coverage | 18.2292% | One axi_write_test run with one write to address 4; configured goal 100% |
| Code statement coverage | 50.3987% | Earlier code-coverage run across 9 files/modules/instances; not a final regression result |

These are historical partial measurements, not a combined or final regression report. No verified full-regression result or per-test PASS/FAIL matrix is currently stored here.

## Result reporting template

For each run, record:
- Simulator and version:
- Date:
- Test name:
- Random seed:
- Compile/elaboration status:
- UVM errors and fatals:
- Scoreboard mismatches:
- Assertion failures:
- Functional coverage:
- Code coverage metrics:
- Final status: PASS / FAIL / INCOMPLETE

Only mark a test PASS after reviewing the complete simulation output. A successful compile alone is not a passing test.
