
# ==========================================
# AXI4-Lite UVM Coverage - Aldec Riviera-PRO
# ==========================================

# Change test name here
set testname axi_all_registers_test

# Create folders
exec mkdir -p logs
exec mkdir -p coverage

# Start transcript log
transcript file ${testname}.log
transcript on

# Start simulation
vsim +access+r +UVM_TESTNAME=$testname

# Run test
run -all

# Save coverage database
acdb save

# Generate coverage report
acdb report -db fcover.acdb -txt \
    -o ${testname}_cov.txt -verbose

# Stop transcript
transcript off

# Organize output files
exec mv ${testname}.log logs/
exec mv ${testname}_cov.txt coverage/
exec mv fcover.acdb coverage/${testname}.acdb

# Display report
echo "========== COVERAGE REPORT =========="
exec cat coverage/${testname}_cov.txt
echo "====================================="

exit
