class axi_monitor extends uvm_monitor;

    `uvm_component_utils(axi_monitor)

    virtual axi4_lite_if vif;
    uvm_analysis_port #(axi_transaction) ap;

    bit [31:0] observed_read_addr;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        ap = new("ap", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual axi4_lite_if)::get(
                this, "", "vif", vif))
            `uvm_fatal("NOVIF", "Virtual interface not configured")
    endfunction

    task run_phase(uvm_phase phase);
        axi_transaction tr;

        forever begin
            @(posedge vif.ACLK);

            if (!vif.ARESETN)
                continue;

            // Tailored to the supplied RTL:
            // AW and W handshakes happen together.
            if (vif.M_AWVALID && vif.M_AWREADY &&
                vif.M_WVALID  && vif.M_WREADY) begin

                tr = axi_transaction::type_id::create("write_tr");
                tr.is_write = 1;
                tr.addr = vif.M_AWADDR;
                tr.data = vif.M_WDATA;
                ap.write(tr);
            end

            if (vif.M_ARVALID && vif.M_ARREADY)
                observed_read_addr = vif.M_ARADDR;

            if (vif.M_RVALID && vif.M_RREADY) begin
                tr = axi_transaction::type_id::create("read_tr");
                tr.is_write = 0;
                tr.addr = observed_read_addr;
                tr.read_data = vif.M_RDATA;
                ap.write(tr);
            end
        end
    endtask

endclass