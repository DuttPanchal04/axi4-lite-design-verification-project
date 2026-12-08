
//============================================================
// BASE SEQUENCE
// Common write/read transaction helper tasks
//============================================================

class axi_base_sequence extends uvm_sequence #(axi_transaction);

    `uvm_object_utils(axi_base_sequence)

    function new(string name = "axi_base_sequence");
        super.new(name);
    endfunction

    // Write transaction
    task write_reg(bit [31:0] addr, bit [31:0] data);
      
        axi_transaction tr;

        tr = axi_transaction::type_id::create("write_tr");

        start_item(tr);

        tr.is_write = 1;
        tr.addr     = addr;
        tr.data     = data;

        finish_item(tr);
      
    endtask

    // Read transaction
    task read_reg(bit [31:0] addr);
        axi_transaction tr;

        tr = axi_transaction::type_id::create("read_tr");

        start_item(tr);

        tr.is_write = 0;
        tr.addr     = addr;
        tr.data     = 0;

        finish_item(tr);
    endtask

endclass


class axi_regression_sequence extends uvm_sequence #(axi_transaction);

    `uvm_object_utils(axi_regression_sequence)

    function new(string name = "axi_regression_sequence");
        super.new(name);
    endfunction

    task body();

        axi_write_sequence          write_seq;
        axi_read_sequence           read_seq;
        axi_write_read_sequence     write_read_seq;
        axi_all_registers_sequence  all_reg_seq;
        axi_overwrite_sequence      overwrite_seq;
        axi_data_patterns_sequence  patterns_seq;
        axi_boundary_sequence       boundary_seq;
        axi_random_sequence         random_seq;
        axi_mixed_access_sequence   mixed_seq;
        axi_reset_values_sequence   reset_seq;
        axi_repeated_access_sequence repeated_seq;

        `uvm_info("REGRESSION", "========== REGRESSION STARTED ==========", UVM_LOW)

        `uvm_info("REGRESSION", "TEST 1: WRITE", UVM_LOW)
        write_seq = axi_write_sequence::type_id::create("write_seq");
        write_seq.start(m_sequencer);

        `uvm_info("REGRESSION", "TEST 2: READ", UVM_LOW)
        read_seq = axi_read_sequence::type_id::create("read_seq");
        read_seq.start(m_sequencer);

        `uvm_info("REGRESSION", "TEST 3: WRITE READ", UVM_LOW)
        write_read_seq = axi_write_read_sequence::type_id::create("write_read_seq");
        write_read_seq.start(m_sequencer);

        `uvm_info("REGRESSION", "TEST 4: ALL REGISTERS", UVM_LOW)
        all_reg_seq = axi_all_registers_sequence::type_id::create("all_reg_seq");
        all_reg_seq.start(m_sequencer);

        `uvm_info("REGRESSION", "TEST 5: OVERWRITE", UVM_LOW)
        overwrite_seq = axi_overwrite_sequence::type_id::create("overwrite_seq");
        overwrite_seq.start(m_sequencer);

        `uvm_info("REGRESSION", "TEST 6: DATA PATTERNS", UVM_LOW)
        patterns_seq = axi_data_patterns_sequence::type_id::create("patterns_seq");
        patterns_seq.start(m_sequencer);

        `uvm_info("REGRESSION", "TEST 7: BOUNDARY", UVM_LOW)
        boundary_seq = axi_boundary_sequence::type_id::create("boundary_seq");
        boundary_seq.start(m_sequencer);

        `uvm_info("REGRESSION", "TEST 8: RANDOM", UVM_LOW)
        random_seq = axi_random_sequence::type_id::create("random_seq");
        random_seq.start(m_sequencer);

        `uvm_info("REGRESSION", "TEST 9: MIXED ACCESS", UVM_LOW)
        mixed_seq = axi_mixed_access_sequence::type_id::create("mixed_seq");
        mixed_seq.start(m_sequencer);

        `uvm_info("REGRESSION", "TEST 10: RESET VALUES", UVM_LOW)
        reset_seq = axi_reset_values_sequence::type_id::create("reset_seq");
        reset_seq.start(m_sequencer);

        `uvm_info("REGRESSION", "TEST 11: REPEATED ACCESS", UVM_LOW)
        repeated_seq = axi_repeated_access_sequence::type_id::create("repeated_seq");
        repeated_seq.start(m_sequencer);

        `uvm_info("REGRESSION", "========== REGRESSION COMPLETED ==========", UVM_LOW)

    endtask

endclass


//============================================================
// 1. BASIC WRITE SEQUENCE
//============================================================

class axi_write_sequence extends axi_base_sequence;

    `uvm_object_utils(axi_write_sequence)

    function new(string name = "axi_write_sequence");
        super.new(name);
    endfunction

    task body();
      
        write_reg(4, 32'hA5A5_1234);
      
    endtask
  

endclass


//============================================================
// 2. BASIC READ SEQUENCE
//============================================================

class axi_read_sequence extends axi_base_sequence;

    `uvm_object_utils(axi_read_sequence)

    function new(string name = "axi_read_sequence");
        super.new(name);
    endfunction

    task body();
        read_reg(4);
    endtask

endclass


//============================================================
// 3. WRITE THEN READ SEQUENCE
//============================================================

class axi_write_read_sequence extends axi_base_sequence;

    `uvm_object_utils(axi_write_read_sequence)

    function new(string name = "axi_write_read_sequence");
        super.new(name);
    endfunction

    task body();
        write_reg(4, 32'hA5A5_1234);
        read_reg(4);
    endtask

endclass


//============================================================
// 4. ALL REGISTERS SEQUENCE
// Write and read all 32 registers
//============================================================

class axi_all_registers_sequence extends axi_base_sequence;

    `uvm_object_utils(axi_all_registers_sequence)

    function new(string name = "axi_all_registers_sequence");
        super.new(name);
    endfunction

    task body();

        bit [31:0] data;

        // Write all registers
        for (int i = 0; i < 32; i++) begin
            data = 32'h1000_0000 + i;
            write_reg(i, data);
        end

        // Read all registers
        for (int i = 0; i < 32; i++) begin
            read_reg(i);
        end

    endtask

endclass


//============================================================
// 5. OVERWRITE SEQUENCE
// Write multiple values to the same address
//============================================================

class axi_overwrite_sequence extends axi_base_sequence;

    `uvm_object_utils(axi_overwrite_sequence)

    function new(string name = "axi_overwrite_sequence");
        super.new(name);
    endfunction

    task body();

        write_reg(5, 32'h1111_1111);
        write_reg(5, 32'h2222_2222);
        write_reg(5, 32'h3333_3333);
        write_reg(5, 32'hAAAA_AAAA);
        write_reg(5, 32'hFFFF_FFFF);

        read_reg(5);

    endtask

endclass


//============================================================
// 6. DATA PATTERNS SEQUENCE
// Test different data patterns
//============================================================

class axi_data_patterns_sequence extends axi_base_sequence;

    `uvm_object_utils(axi_data_patterns_sequence)

    function new(string name = "axi_data_patterns_sequence");
        super.new(name);
    endfunction

    task body();

        // Fixed patterns
        write_reg(4, 32'h0000_0000);
        read_reg(4);

        write_reg(4, 32'hFFFF_FFFF);
        read_reg(4);

        write_reg(4, 32'hAAAA_AAAA);
        read_reg(4);

        write_reg(4, 32'h5555_5555);
        read_reg(4);

        // Walking 1 pattern
        for (int i = 0; i < 32; i++) begin
            write_reg(4, (32'h0000_0001 << i));
            read_reg(4);
        end

        // Walking 0 pattern
        for (int i = 0; i < 32; i++) begin
            write_reg(4, ~(32'h0000_0001 << i));
            read_reg(4);
        end

    endtask

endclass


//============================================================
// 7. BOUNDARY ADDRESS SEQUENCE
// Test lowest and highest valid addresses
//============================================================

class axi_boundary_sequence extends axi_base_sequence;

    `uvm_object_utils(axi_boundary_sequence)

    function new(string name = "axi_boundary_sequence");
        super.new(name);
    endfunction

    task body();

        write_reg(0, 32'h1234_5678);
        read_reg(0);

        write_reg(31, 32'h8765_4321);
        read_reg(31);

    endtask

endclass


//============================================================
// 8. RANDOM TRANSACTION SEQUENCE
// Generate 100 random read/write transactions
//============================================================

class axi_random_sequence extends axi_base_sequence;

    `uvm_object_utils(axi_random_sequence)

    function new(string name = "axi_random_sequence");
        super.new(name);
    endfunction

    task body();

        axi_transaction tr;

        repeat (100) begin

            tr = axi_transaction::type_id::create("random_tr");

            start_item(tr);

            if (!tr.randomize()) begin
                `uvm_fatal("RANDOM", "Transaction randomization failed")
            end

            finish_item(tr);

        end

    endtask

endclass


//============================================================
// 9. MIXED ACCESS SEQUENCE
// Interleaved writes and reads
//============================================================

class axi_mixed_access_sequence extends axi_base_sequence;

    `uvm_object_utils(axi_mixed_access_sequence)

    function new(string name = "axi_mixed_access_sequence");
        super.new(name);
    endfunction

    task body();

        write_reg(0, 32'hAAAA_0000);
        write_reg(5, 32'hBBBB_1111);
        read_reg(0);

        write_reg(10, 32'hCCCC_2222);
        read_reg(5);

        write_reg(15, 32'hDDDD_3333);
        read_reg(10);

        write_reg(20, 32'hEEEE_4444);
        read_reg(15);

        read_reg(20);

    endtask

endclass


//============================================================
// 10. RESET VALUES SEQUENCE
// Check all registers after initial reset
//============================================================

class axi_reset_values_sequence extends axi_base_sequence;

    `uvm_object_utils(axi_reset_values_sequence)

    function new(string name = "axi_reset_values_sequence");
        super.new(name);
    endfunction

    task body();

        // All registers are expected to contain zero
        // following the DUT's initial reset.

        for (int i = 0; i < 32; i++) begin
            read_reg(i);
        end

    endtask

endclass


//============================================================
// 11. REPEATED ACCESS SEQUENCE
// Repeated writes and reads to the same register
//============================================================

class axi_repeated_access_sequence extends axi_base_sequence;

    `uvm_object_utils(axi_repeated_access_sequence)

    function new(string name = "axi_repeated_access_sequence");
        super.new(name);
    endfunction

    task body();

        repeat (10) begin

            write_reg(7, $urandom);
            read_reg(7);

        end

    endtask

endclass
