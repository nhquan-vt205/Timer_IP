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
  constraint c_read_zero { (op != APB_WRITE) -> (wdata == 0 && strb == 0); }
  constraint c_aligned   { soft addr[1:0] == 2'b00; } 
  constraint c_cycles    { soft cycles inside {[1:8]}; }

  function new(string name = "apb_item");
    super.new(name);
  endfunction

  // 6.3 One line per item (format in the table of 6.3)
  virtual function string convert2string();
    case (op) 
      APB_READ:  return $sformatf("READ  addr=0x%03h | prdata=0x%08h pslverr=%b | exp_prdata=0x%08h exp_pslverr=%b", addr, prdata, pslverr, exp_prdata, exp_pslverr);
      APB_WRITE: return $sformatf("WRITE addr=0x%03h wdata=0x%08h strb=%04b | prdata=0x%08h pslverr=%b | exp_prdata=0x%08h exp_pslverr=%b", addr, wdata, strb, prdata, pslverr, exp_prdata, exp_pslverr);
      default:   return $sformatf("IDLE  cycles=%0d", cycles);
    endcase
  endfunction

endclass
