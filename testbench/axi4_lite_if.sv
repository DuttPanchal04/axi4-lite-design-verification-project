interface axi4_lite_if(input logic ACLK);

    logic ARESETN;
    logic read_s, write_s;
    logic [31:0] address;
    logic [31:0] W_data;

    // Write address channel
    wire [31:0] M_AWADDR;
    wire M_AWVALID, M_AWREADY;

    // Write data channel
    wire [31:0] M_WDATA;
    wire [3:0]  M_WSTRB;
    wire M_WVALID, M_WREADY;

    // Write response channel
    wire [1:0] M_BRESP;
    wire M_BVALID, M_BREADY;

    // Read address channel
    wire [31:0] M_ARADDR;
    wire M_ARVALID, M_ARREADY;

    // Read data channel
    wire [31:0] M_RDATA;
    wire [1:0] M_RRESP;
    wire M_RVALID, M_RREADY;
  
      // ------------------------------------------------
    // AXI4-Lite Protocol Assertions
    // ------------------------------------------------

    `ifndef DISABLE_SVA

    // Write address stability
    property p_aw_stable;
        @(posedge ACLK)
        disable iff (!ARESETN)
        M_AWVALID && !M_AWREADY
        |=> M_AWVALID && $stable(M_AWADDR);
    endproperty

    assert property (p_aw_stable);

    // Write data stability
    property p_w_stable;
        @(posedge ACLK)
        disable iff (!ARESETN)
        M_WVALID && !M_WREADY
        |=> M_WVALID && $stable(M_WDATA);
    endproperty

    assert property (p_w_stable);

    // Read address stability
    property p_ar_stable;
        @(posedge ACLK)
        disable iff (!ARESETN)
        M_ARVALID && !M_ARREADY
        |=> M_ARVALID && $stable(M_ARADDR);
    endproperty

    assert property (p_ar_stable);

    // Read response stability
    property p_r_stable;
        @(posedge ACLK)
        disable iff (!ARESETN)
        M_RVALID && !M_RREADY
        |=> M_RVALID && $stable(M_RDATA);
    endproperty

    assert property (p_r_stable);

`endif
      
endinterface