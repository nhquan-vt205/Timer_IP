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
    analysis_export = new("analysis_export", this);
  endfunction

  // Called by the monitor's ap.write() for every completed transfer
  virtual function void write(apb_item t);
    compare_field("pslverr", t, t.pslverr, t.exp_pslverr);
    compare_field("prdata",  t, t.prdata,  t.exp_prdata);
  endfunction

  protected function void compare_field(string what, apb_item t,
                                        logic [31:0] act, logic [31:0] exp);
    n_checks++;
    if (act === exp) begin
      n_pass++;
      `uvm_info("SB", $sformatf("%-7s PASS | %s", what, t.convert2string()), UVM_HIGH)
    end
    else begin
      n_fail++;
      `uvm_error("SB_MISMATCH", $sformatf("%-7s expected=0x%0h actual=0x%0h | %s",
                                          what, exp, act, t.convert2string()))
    end
  endfunction

  virtual function void check_phase(uvm_phase phase);
    if (n_checks == 0)
      `uvm_error("SB_EMPTY", "no transfer checked")
  endfunction

  virtual function void report_phase(uvm_phase phase);
    `uvm_info("SB", $sformatf("checks=%0d pass=%0d fail=%0d", n_checks, n_pass, n_fail), UVM_NONE)
  endfunction

endclass
