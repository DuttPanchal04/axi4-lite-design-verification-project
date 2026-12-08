class axi_driver extends uvm_driver #(axi_transaction);

    `uvm_component_utils(axi_driver)

    virtual axi4_lite_if vif;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual axi4_lite_if)::get(
                this, "", "vif", vif))
            `uvm_fatal("NOVIF", "Virtual interface not configured")
    endfunction

    task run_phase(uvm_phase phase);
        axi_transaction tr;

        vif.read_s  = 0;
        vif.write_s = 0;

        wait (vif.ARESETN == 1);

        forever begin
            seq_item_port.get_next_item(tr);

            @(negedge vif.ACLK);
            vif.address = tr.addr;
            vif.W_data  = tr.data;

            if (tr.is_write) begin
                vif.write_s = 1;
                @(negedge vif.ACLK);
                vif.write_s = 0;

                // Wait for write response handshake
                do @(posedge vif.ACLK);
                while (!(vif.M_BVALID && vif.M_BREADY));

                `uvm_info("DRIVER",
                    "Write response received", UVM_MEDIUM)
            end
            else begin
                vif.read_s = 1;
                @(negedge vif.ACLK);
                vif.read_s = 0;

                // Wait for read data handshake
                do @(posedge vif.ACLK);
                while (!(vif.M_RVALID && vif.M_RREADY));

                tr.read_data = vif.M_RDATA;

                `uvm_info("DRIVER",
                    $sformatf("Read data = 0x%08h", tr.read_data),
                    UVM_MEDIUM)
            end

            seq_item_port.item_done();
        end
    endtask

endclass