
#!/bin/bash
set -e

# ==========================================
# AXI4-Lite UVM Coverage - Synopsys VCS
# ==========================================

# Change test name here
testname=axi_all_registers_test

# Clean previous build and coverage
rm -rf simv simv.daidir csrc ucli.key vc_hdrs.h \
       cov.vdb urgReport *.vpd *.log

mkdir -p logs
mkdir -p coverage

# ------------------------------------------
# Compile
# ------------------------------------------

vcs -full64 -sverilog \
    -ntb_opts uvm-1.2 \
    -timescale=1ns/1ns \
    -cm line+cond+branch+tgl+assert \
    -cm_dir cov.vdb \
    -l compile.log \
    axi4_lite_master.sv \
    axi4_lite_slave.sv \
    axi4_lite_if.sv \
    axi_transaction.sv \
    axi_sequencer.sv \
    axi_driver.sv \
    axi_monitor.sv \
    axi_agent.sv \
    axi_scoreboard.sv \
    axi_coverage.sv \
    axi_env.sv \
    axi_sequences.sv \
    axi_tests.sv \
    tb_top.sv

# ------------------------------------------
# Run simulation
# ------------------------------------------

./simv \
    -cm line+cond+branch+tgl+assert \
    -cm_dir cov.vdb \
    +ntb_random_seed=1 \
    +UVM_TESTNAME=$testname \
    -l sim.log

# ------------------------------------------
# Generate coverage report
# ------------------------------------------

urg -dir cov.vdb \
    -format both \
    -report urgReport

# Organize logs
mv compile.log sim.log logs/

# Organize coverage
mv cov.vdb coverage/
mv urgReport coverage/

echo "========== VCS COVERAGE SUMMARY =========="

if [ -f coverage/urgReport/dashboard.txt ]; then
    cat coverage/urgReport/dashboard.txt
else
    echo "Check coverage/urgReport/index.html"
fi

echo "=========================================="
