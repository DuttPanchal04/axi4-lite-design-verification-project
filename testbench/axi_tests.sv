//============================================================
// BASE TEST
//============================================================

class axi_base_test extends uvm_test;

  `uvm_component_utils(axi_base_test)

  axi_env env;

  function new(string name = "axi_base_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    env = axi_env::type_id::create("env", this);

  endfunction

endclass


class axi_regression_test extends uvm_test;

    `uvm_component_utils(axi_regression_test)

    axi_env env;

    function new(string name = "axi_regression_test",
                 uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = axi_env::type_id::create("env", this);

    endfunction

    task run_phase(uvm_phase phase);

        axi_regression_sequence regression_seq;

        phase.raise_objection(this);

        `uvm_info("REGRESSION_TEST",
                  "Starting AXI4-Lite Regression",
                  UVM_LOW)

        regression_seq =
            axi_regression_sequence::type_id::create("regression_seq");

        regression_seq.start(env.agent.sequencer);

        `uvm_info("REGRESSION_TEST",
                  "AXI4-Lite Regression Finished",
                  UVM_LOW)

        phase.drop_objection(this);

    endtask

endclass

//============================================================
// 1. BASIC WRITE TEST
//============================================================

class axi_write_test extends axi_base_test;

  `uvm_component_utils(axi_write_test)

  function new(string name = "axi_write_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    axi_write_sequence seq;

    phase.raise_objection(this);

    seq = axi_write_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

//============================================================
// 2. BASIC READ TEST
//============================================================

class axi_read_test extends axi_base_test;

  `uvm_component_utils(axi_read_test)

  function new(string name = "axi_read_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    axi_read_sequence seq;

    phase.raise_objection(this);

    seq = axi_read_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

//============================================================
// 3. WRITE-READ TEST
//============================================================

class axi_write_read_test extends axi_base_test;

  `uvm_component_utils(axi_write_read_test)

  function new(string name = "axi_write_read_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    axi_write_read_sequence seq;

    phase.raise_objection(this);

    seq = axi_write_read_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

//============================================================
// 4. ALL REGISTERS TEST
//============================================================

class axi_all_registers_test extends axi_base_test;

  `uvm_component_utils(axi_all_registers_test)

  function new(string name = "axi_all_registers_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    axi_all_registers_sequence seq;

    phase.raise_objection(this);

    seq = axi_all_registers_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

//============================================================
// 5. OVERWRITE TEST
//============================================================

class axi_overwrite_test extends axi_base_test;

  `uvm_component_utils(axi_overwrite_test)

  function new(string name = "axi_overwrite_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    axi_overwrite_sequence seq;

    phase.raise_objection(this);

    seq = axi_overwrite_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

//============================================================
// 6. DATA PATTERNS TEST
//============================================================

class axi_data_patterns_test extends axi_base_test;

  `uvm_component_utils(axi_data_patterns_test)

  function new(string name = "axi_data_patterns_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    axi_data_patterns_sequence seq;

    phase.raise_objection(this);

    seq = axi_data_patterns_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

//============================================================
// 7. BOUNDARY TEST
//============================================================

class axi_boundary_test extends axi_base_test;

  `uvm_component_utils(axi_boundary_test)

  function new(string name = "axi_boundary_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    axi_boundary_sequence seq;

    phase.raise_objection(this);

    seq = axi_boundary_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

//============================================================
// 8. RANDOM TEST
//============================================================

class axi_random_test extends axi_base_test;

  `uvm_component_utils(axi_random_test)

  function new(string name = "axi_random_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    axi_random_sequence seq;

    phase.raise_objection(this);

    seq = axi_random_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

//============================================================
// 9. MIXED ACCESS TEST
//============================================================

class axi_mixed_access_test extends axi_base_test;

  `uvm_component_utils(axi_mixed_access_test)

  function new(string name = "axi_mixed_access_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    axi_mixed_access_sequence seq;

    phase.raise_objection(this);

    seq = axi_mixed_access_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

//============================================================
// 10. RESET VALUES TEST
//============================================================

class axi_reset_values_test extends axi_base_test;

  `uvm_component_utils(axi_reset_values_test)

  function new(string name = "axi_reset_values_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    axi_reset_values_sequence seq;

    phase.raise_objection(this);

    seq = axi_reset_values_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

//============================================================
// 11. REPEATED ACCESS TEST
//============================================================

class axi_repeated_access_test extends axi_base_test;

  `uvm_component_utils(axi_repeated_access_test)

  function new(string name = "axi_repeated_access_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    axi_repeated_access_sequence seq;

    phase.raise_objection(this);

    seq = axi_repeated_access_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass