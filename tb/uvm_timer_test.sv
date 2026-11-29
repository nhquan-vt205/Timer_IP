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
    env = timer_env::type_id::create("env", this);
  endfunction

  virtual function void end_of_elaboration_phase(uvm_phase phase);
    uvm_top.print_topology();
  endfunction

  // Sequence run by this test; each concrete test overrides it
  virtual function timer_base_seq create_seq();
    return timer_base_seq::type_id::create("seq");
  endfunction

  virtual task run_phase(uvm_phase phase);
    timer_base_seq seq = create_seq();
    phase.raise_objection(this);
    seq.start(env.agent.sqr);
    #100ns;                              // drain: let the last transfer finish
    phase.drop_objection(this);
  endtask

  virtual function void report_phase(uvm_phase phase);
    uvm_report_server srv = uvm_report_server::get_server();
    int unsigned n = srv.get_severity_count(UVM_ERROR) + srv.get_severity_count(UVM_FATAL);
    if (n == 0) `uvm_info("TEST", "** TEST PASSED **", UVM_NONE)
    else        `uvm_info("TEST", $sformatf("** TEST FAILED ** errors=%0d", n), UVM_NONE)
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
    return timer_smoke_seq::type_id::create("seq");
  endfunction

endclass

class timer_reg_rw_test extends timer_base_test;

  `uvm_component_utils(timer_reg_rw_test)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function timer_base_seq create_seq();
    return timer_reg_rw_seq::type_id::create("seq");
  endfunction

endclass

class timer_cnt_test extends timer_base_test;

  `uvm_component_utils(timer_cnt_test)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function timer_base_seq create_seq();
    return timer_cnt_seq::type_id::create("seq");
  endfunction

endclass
