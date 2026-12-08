class axi_transaction extends uvm_sequence_item;

    rand bit is_write;
    rand bit [31:0] addr;
    rand bit [31:0] data;

    bit [31:0] read_data;

    `uvm_object_utils(axi_transaction)

    function new(string name = "axi_transaction");
        super.new(name);
    endfunction

    constraint valid_address {
        addr inside {[0:31]};
    }

    function string convert2string();
        return $sformatf(
            "op=%s addr=%0d data=0x%08h read=0x%08h",
            is_write ? "WRITE" : "READ",
            addr, data, read_data
        );
    endfunction

endclass