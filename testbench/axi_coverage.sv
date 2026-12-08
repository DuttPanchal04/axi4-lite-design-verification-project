class axi_coverage extends uvm_subscriber #(axi_transaction);

    `uvm_component_utils(axi_coverage)

    bit        tr_is_write;
    bit [31:0] tr_addr;

    covergroup axi_cg;

        cp_operation: coverpoint tr_is_write {
            bins read_op  = {0};
            bins write_op = {1};
        }

        cp_address: coverpoint tr_addr {
            bins registers[32] = {[0:31]};
        }

        operation_address: cross cp_operation, cp_address;

    endgroup

    function new(string name, uvm_component parent);
        super.new(name, parent);
        axi_cg = new();
    endfunction

    function void write(axi_transaction t);

        tr_is_write = t.is_write;
        tr_addr     = t.addr;

        axi_cg.sample();

    endfunction

endclass