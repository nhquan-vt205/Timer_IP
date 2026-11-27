// ============================================================================
// File      : uvm_apb_item.sv (included by uvm_timer_pkg.sv)
// Contents  : class apb_item - one driver operation: APB READ / WRITE or IDLE
//             cycles. Request fields are rand; observed fields are filled by
//             the monitor (DUT outputs and model expected values).
// Spec      : doc/uvm/timer_uvm_spec.md section 6
// ============================================================================

class apb_item extends uvm_sequence_item;

  `uvm_object_utils(apb_item)

  // 6.1 Request fields (rand, set by the sequence)
  rand apb_op_e     op;
  rand bit [11:0]   addr;
  rand bit [31:0]   wdata;
  rand bit [3:0]    strb;
  rand int unsigned cycles;

  // 6.1 Observed fields (filled by the monitor)
  logic [31:0]      prdata;
  logic             pslverr;
  logic [31:0]      exp_prdata;
  logic             exp_pslverr;

  // 6.2 Constraints
  // TODO(6.2): constraint c_read_zero { ... }
  // TODO(6.2): constraint c_aligned   { ... }
  // TODO(6.2): constraint c_cycles    { ... }

  function new(string name = "apb_item");
    super.new(name);
  endfunction

  // 6.3 One line per item (format in the table of 6.3)
  virtual function string convert2string();
    // TODO(6.3)
    return "";
  endfunction

endclass
