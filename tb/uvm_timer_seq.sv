// ============================================================================
// File      : uvm_timer_seq.sv (included by uvm_timer_pkg.sv)
// Contents  : timer_base_seq (helper tasks wr / rd / idle) and the sequences
//             timer_smoke_seq, timer_reg_rw_seq, timer_cnt_seq. Sequences
//             only generate stimulus; the scoreboard checks.
// Spec      : doc/uvm/timer_uvm_spec.md section 10
// ============================================================================

// ----------------------------------------------------------------------------
// timer_base_seq
// ----------------------------------------------------------------------------
class timer_base_seq extends uvm_sequence #(apb_item);

  `uvm_object_utils(timer_base_seq)

  function new(string name = "timer_base_seq");
    super.new(name);
  endfunction

  virtual task body();
    // empty: the concrete sequences override it
  endtask

  // One write: create, start_item, randomize with {...}, finish_item
  task wr(bit [11:0] a, bit [31:0] d, bit [3:0] s = 4'hF);
    // TODO(10.1)
  endtask

  // One read
  task rd(bit [11:0] a);
    // TODO(10.1)
  endtask

  // n idle cycles
  task idle(int unsigned n);
    // TODO(10.1)
  endtask

endclass

// ----------------------------------------------------------------------------
// timer_smoke_seq - read the 8 registers and one reserved address
// ----------------------------------------------------------------------------
class timer_smoke_seq extends timer_base_seq;

  `uvm_object_utils(timer_smoke_seq)

  function new(string name = "timer_smoke_seq");
    super.new(name);
  endfunction

  virtual task body();
    // TODO(10.2)
  endtask

endclass

// ----------------------------------------------------------------------------
// timer_reg_rw_seq - R/W, byte strobe, TCR error, reserved RAZ/WI
// ----------------------------------------------------------------------------
class timer_reg_rw_seq extends timer_base_seq;

  `uvm_object_utils(timer_reg_rw_seq)

  function new(string name = "timer_reg_rw_seq");
    super.new(name);
  endfunction

  virtual task body();
    // TODO(10.2)
  endtask

endclass

// ----------------------------------------------------------------------------
// timer_cnt_seq - counting, compare match, W1C clear, hardware clear
// ----------------------------------------------------------------------------
class timer_cnt_seq extends timer_base_seq;

  `uvm_object_utils(timer_cnt_seq)

  function new(string name = "timer_cnt_seq");
    super.new(name);
  endfunction

  virtual task body();
    // TODO(10.2)
  endtask

endclass
