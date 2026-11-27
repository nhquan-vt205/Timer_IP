// ============================================================================
// File      : uvm_timer_scoreboard.sv (included by uvm_timer_pkg.sv)
// Contents  : class timer_scoreboard - compares prdata / pslverr of every
//             completed transfer with the model values carried by the item;
//             counts PASS / FAIL; fails a test that checked nothing
// Spec      : doc/uvm/timer_uvm_spec.md section 8
// ============================================================================

class timer_scoreboard extends uvm_scoreboard;

  `uvm_component_utils(timer_scoreboard)

  uvm_analysis_imp #(apb_item, timer_scoreboard) analysis_export;

  int unsigned n_checks;
  int unsigned n_pass;
  int unsigned n_fail;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO(8): analysis_export = new("analysis_export", this);
  endfunction

  // Called by the monitor's ap.write() for every completed transfer
  virtual function void write(apb_item t);
    // TODO(8): compare_field("pslverr", ...); compare_field("prdata", ...);
  endfunction

  protected function void compare_field(string what, apb_item t,
                                        logic [31:0] act, logic [31:0] exp);
    // TODO(8): n_checks++; act === exp -> n_pass++ (UVM_HIGH) else
    //          n_fail++, `uvm_error("SB_MISMATCH", ...)
  endfunction

  virtual function void check_phase(uvm_phase phase);
    // TODO(8): n_checks == 0 -> `uvm_error("SB_EMPTY", "no transfer checked")
  endfunction

  virtual function void report_phase(uvm_phase phase);
    // TODO(8): `uvm_info("SB", "checks=.. pass=.. fail=..", UVM_NONE)
  endfunction

endclass
