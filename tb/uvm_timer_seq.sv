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
    apb_item it = apb_item::type_id::create("it");
    start_item(it);
    if (!it.randomize() with { op == APB_WRITE; addr == a; wdata == d; strb == s; }) begin
      `uvm_fatal("RAND", "Failed to randomize apb_item")
    end
    finish_item(it);
  endtask

  // One read
  task rd(bit [11:0] a);
    apb_item it = apb_item::type_id::create("it");
    start_item(it);
    if (!it.randomize() with { op == APB_READ; addr == a; }) begin
      `uvm_fatal("RAND", "Failed to randomize apb_item")
    end
    finish_item(it);
  endtask

  // n idle cycles
  task idle(int unsigned n);
    apb_item it = apb_item::type_id::create("it");
    start_item(it);
    if (!it.randomize() with { op == APB_IDLE; cycles == n; }) begin
      `uvm_fatal("RAND", "Failed to randomize apb_item")
    end
    finish_item(it);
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
    rd(ADDR_TCR);
    rd(ADDR_TDR0);
    rd(ADDR_TDR1);
    rd(ADDR_TCMP0);
    rd(ADDR_TCMP1);
    rd(ADDR_TIER);
    rd(ADDR_TISR);
    rd(ADDR_THCSR);
    rd(ADDR_RSVD);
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
    bit [11:0] data_regs[4] = '{ADDR_TCMP0, ADDR_TCMP1, ADDR_TDR0, ADDR_TDR1};
    bit [11:0] bit0_regs[2] = '{ADDR_TIER, ADDR_THCSR};
    foreach (data_regs[i]) begin
      wr(data_regs[i], 32'hA5A5_5A5A);
      rd(data_regs[i]);
      wr(data_regs[i], 32'h1234_5678, 4'b0001);   // byte 0 only
      rd(data_regs[i]);
    end
    foreach (bit0_regs[i]) begin
      wr(bit0_regs[i], 32'hFFFF_FFFF);
      rd(bit0_regs[i]);
    end
    wr(ADDR_TCR, 32'h0000_0302);                  // DIV_VAL 3, DIV_EN 1: legal
    rd(ADDR_TCR);
    wr(ADDR_TCR, 32'h0000_0900);                  // DIV_VAL 9: pslverr, no change
    rd(ADDR_TCR);
    wr(ADDR_RSVD, 32'hFFFF_FFFF);
    rd(ADDR_RSVD);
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
    wr(ADDR_TCMP0, 32'd40);
    wr(ADDR_TCMP1, 32'd0);
    wr(ADDR_TIER,  32'd1);
    wr(ADDR_TCR,   32'h0000_0001);                // TIM_EN = 1
    repeat (3) rd(ADDR_TDR0);
    idle(30);
    rd(ADDR_TISR);                                // INT_ST = 1 after the match
    wr(ADDR_TISR, 32'd1);                         // W1C clear
    rd(ADDR_TISR);
    wr(ADDR_TCR, 32'd0);                          // TIM_EN 1 -> 0 clears the counter
    rd(ADDR_TDR0);
    rd(ADDR_TDR1);
  endtask

endclass
