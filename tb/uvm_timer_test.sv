// ============================================================================
// File      : uvm_timer_test.sv (included by uvm_timer_pkg.sv)
// Contents  : timer_base_test (builds the env, runs the sequence returned by
//             create_seq(), prints the verdict) and the tests
//             timer_smoke_test, timer_reg_rw_test, timer_cnt_test.
//             Select with +UVM_TESTNAME=<test> (make uvm TEST=<test>).
// Spec      : doc/uvm/timer_uvm_spec.md section 11
// ============================================================================

// ----------------------------------------------------------------------------
// timer_base_test
// ----------------------------------------------------------------------------
class timer_base_test extends uvm_test;

  `uvm_component_utils(timer_base_test)

  timer_env env;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO(11.1): env = timer_env::type_id::create("env", this);
  endfunction

  virtual function void end_of_elaboration_phase(uvm_phase phase);
    // TODO(11.1): uvm_top.print_topology();
  endfunction

  // Sequence run by this test; each concrete test overrides it
  virtual function timer_base_seq create_seq();
    return timer_base_seq::type_id::create("seq");
  endfunction

  virtual task run_phase(uvm_phase phase);
    // TODO(11.1): seq = create_seq(); raise objection; seq.start(env.agent.sqr);
    //             #100ns; drop objection
  endtask

  virtual function void report_phase(uvm_phase phase);
    // TODO(11.1): UVM_ERROR + UVM_FATAL count -> "** TEST PASSED **" / "** TEST FAILED ** errors=<n>"
  endfunction

endclass

// ----------------------------------------------------------------------------
// Concrete tests: only create_seq() differs
// ----------------------------------------------------------------------------
class timer_smoke_test extends timer_base_test;

  `uvm_component_utils(timer_smoke_test)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function timer_base_seq create_seq();
    // TODO(11.2): return timer_smoke_seq::type_id::create("seq");
    return super.create_seq();
  endfunction

endclass

class timer_reg_rw_test extends timer_base_test;

  `uvm_component_utils(timer_reg_rw_test)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function timer_base_seq create_seq();
    // TODO(11.2): return timer_reg_rw_seq::type_id::create("seq");
    return super.create_seq();
  endfunction

endclass

class timer_cnt_test extends timer_base_test;

  `uvm_component_utils(timer_cnt_test)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function timer_base_seq create_seq();
    // TODO(11.2): return timer_cnt_seq::type_id::create("seq");
    return super.create_seq();
  endfunction

endclass
