// ============================================================================
// File      : uvm_timer_if.sv
// Contents  : interface timer_if - every timer_top pin, the golden model
//             outputs (exp_*) and the clocking blocks drv_cb / mon_cb
// Spec      : doc/uvm/timer_uvm_spec.md section 4 (timing: section 3)
// ============================================================================
`timescale 1ns/1ps

interface timer_if (input logic sys_clk);

  // --------------------------------------------------------------------------
  // 4.1 Signals (each one has exactly one driver)
  // --------------------------------------------------------------------------
  // DUT inputs - driven by apb_driver through drv_cb
  logic        sys_rst_n = 1'b0;   // 0 from time 0 until the driver releases it
  logic        tim_psel;
  logic        tim_penable;
  logic        tim_pwrite;
  logic [11:0] tim_paddr;
  logic [31:0] tim_pwdata;
  logic [3:0]  tim_pstrb;
  logic        dbg_mode;

  // DUT outputs - driven by u_dut
  logic [31:0] tim_prdata;
  logic        tim_pready;
  logic        tim_pslverr;
  logic        tim_int;

  // Golden model outputs - driven by u_model
  logic [31:0] exp_prdata;
  logic        exp_pready;
  logic        exp_pslverr;
  logic        exp_tim_int;

  // --------------------------------------------------------------------------
  // 4.2 Clocking blocks
  // --------------------------------------------------------------------------
  clocking drv_cb @(posedge sys_clk);
    default input #1step output #1ns;
      output sys_rst_n,
             tim_psel,
             tim_penable,
             tim_pwrite,
             tim_paddr,
             tim_pwdata,
             tim_pstrb,
             dbg_mode;
      input  tim_pready;
  endclocking
  
  clocking mon_cb @(posedge sys_clk);
    default input #1step;
    input sys_rst_n,
          tim_psel,
          tim_penable,
          tim_pwrite,
          tim_paddr,
          tim_pwdata,
          tim_pstrb,
          dbg_mode,
          tim_prdata,
          tim_pready,
          tim_pslverr,
          tim_int,
          exp_prdata,
          exp_pready,
          exp_pslverr,
          exp_tim_int;
  endclocking

endinterface
