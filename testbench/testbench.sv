import uvm_pkg::*;
`include "uvm_macros.svh"

`include "axi4_lite_if.sv"
`include "axi_transaction.sv"
`include "axi_sequencer.sv"
`include "axi_driver.sv"
`include "axi_monitor.sv"
`include "axi_agent.sv"
`include "axi_scoreboard.sv"
`include "axi_coverage.sv"
`include "axi_env.sv"
`include "axi_sequences.sv"
`include "axi_tests.sv"


module tb_top;

  bit ACLK = 0;

  always #5 ACLK = ~ACLK;

  axi4_lite_if vif(ACLK);

  axi4_lite_top dut (
    .ACLK     (ACLK),
    .ARESETN  (vif.ARESETN),
    .read_s   (vif.read_s),
    .write_s  (vif.write_s),
    .address  (vif.address),
    .W_data   (vif.W_data)
  );

  // Connect internal DUT signals to monitor interface.
  assign vif.M_AWADDR  = dut.M_AWADDR;
  assign vif.M_AWVALID = dut.M_AWVALID;
  assign vif.M_AWREADY = dut.S_AWREADY;

  assign vif.M_WDATA   = dut.M_WDATA;
  assign vif.M_WSTRB   = dut.M_WSTRB;
  assign vif.M_WVALID  = dut.M_WVALID;
  assign vif.M_WREADY  = dut.S_WREADY;

  assign vif.M_BRESP   = dut.S_BRESP;
  assign vif.M_BVALID  = dut.S_BVALID;
  assign vif.M_BREADY  = dut.M_BREADY;

  assign vif.M_ARADDR  = dut.M_ARADDR;
  assign vif.M_ARVALID = dut.M_ARVALID;
  assign vif.M_ARREADY = dut.M_ARREADY;

  assign vif.M_RDATA   = dut.S_RDATA;
  assign vif.M_RRESP   = dut.S_RRESP;
  assign vif.M_RVALID  = dut.S_RVALID;
  assign vif.M_RREADY  = dut.M_RREADY;

  initial begin
    
    $dumpfile("waveform.vcd");
    $dumpvars(0, tb_top);
    
  end
  
  initial begin
    
    vif.ARESETN = 0;
    vif.read_s  = 0;
    vif.write_s = 0;
    vif.address = 0;
    vif.W_data  = 0;

    repeat (5) @(negedge ACLK);
    vif.ARESETN = 1;
    
  end

  initial begin
    
    uvm_config_db#(virtual axi4_lite_if)::set(null, "*", "vif", vif);

    run_test("axi_regression_test");

  end

endmodule