class axi_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(axi_scoreboard)

    uvm_analysis_imp #(axi_transaction, axi_scoreboard) analysis_export;

    bit [31:0] expected_mem [0:31];
    bit [31:0] written [0:31];

    function new(string name, uvm_component parent);
        super.new(name, parent);
        analysis_export = new("analysis_export", this);

        foreach (expected_mem[i]) begin
            expected_mem[i] = 0;
            written[i] = 0;
        end
    endfunction

    function void write(axi_transaction tr);

        if (tr.addr > 31) begin
            `uvm_error("SCOREBOARD", "Address outside register array")
            return;
        end

        if (tr.is_write) begin
            expected_mem[tr.addr] = tr.data;
            written[tr.addr] = 1;

            `uvm_info("SCOREBOARD",
                $sformatf("WRITE addr=%0d data=0x%08h",
                          tr.addr, tr.data),
                UVM_MEDIUM)
        end
        else begin
            if (tr.read_data !== expected_mem[tr.addr]) begin
                `uvm_error("SCOREBOARD",
                    $sformatf(
                        "READ MISMATCH addr=%0d expected=0x%08h actual=0x%08h",
                        tr.addr, expected_mem[tr.addr], tr.read_data))
            end
            else begin
                `uvm_info("SCOREBOARD",
                    $sformatf(
                        "READ PASS addr=%0d data=0x%08h",
                        tr.addr, tr.read_data),
                    UVM_MEDIUM)
            end
        end
    endfunction

endclass