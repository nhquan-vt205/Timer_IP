// ============================================================================
// File      : uvm_tb_top.sv
// Contents  : module tb_uvm_top - clock, timer_if, DUT timer_top, golden
//             model tb_timer_top_model (reused unchanged), config_db of the
//             virtual interface and run_test() (+UVM_TESTNAME)
// Spec      : doc/uvm/timer_uvm_spec.md section 12.1
// ============================================================================
`timescale 1ns/1ps

module tb_uvm_top;

  import uvm_pkg::*;
  import timer_uvm_pkg::*;
  `include "uvm_macros.svh"

  // Clock: 20 ns, first rising edge at 10 ns (reset is driven by apb_driver)
  logic sys_clk;

  initial sys_clk = 1'b0;
  always #10 sys_clk = ~sys_clk;

  // Interface
  timer_if vif (.sys_clk(sys_clk));

  // DUT - every port to the vif signal of the same name
    timer_top u_dut (
    .sys_clk     (sys_clk),
    .sys_rst_n   (vif.sys_rst_n),
    .tim_psel    (vif.tim_psel),
    .tim_pwrite  (vif.tim_pwrite),
    .tim_penable (vif.tim_penable),
    .tim_paddr   (vif.tim_paddr),
    .tim_pwdata  (vif.tim_pwdata),
    .tim_pstrb   (vif.tim_pstrb),
    .tim_prdata  (vif.tim_prdata),
    .tim_pready  (vif.tim_pready),
    .tim_pslverr (vif.tim_pslverr),
    .tim_int     (vif.tim_int),
    .dbg_mode    (vif.dbg_mode)
  );

  // Golden model - inputs = vif pins, outputs -> vif.exp_*
  tb_timer_top_model u_model (
    .clk_i         (sys_clk),
    .rst_n_i       (vif.sys_rst_n),
    .s_psel_i      (vif.tim_psel),
    .s_penable_i   (vif.tim_penable),
    .s_pwrite_i    (vif.tim_pwrite),
    .s_paddr_i     (vif.tim_paddr),
    .s_pwdata_i    (vif.tim_pwdata),
    .s_pstrb_i     (vif.tim_pstrb),
    .s_dbg_mode_i  (vif.dbg_mode),
    .exp_prdata_o  (vif.exp_prdata),
    .exp_pready_o  (vif.exp_pready),
    .exp_pslverr_o (vif.exp_pslverr),
    .exp_tim_int_o (vif.exp_tim_int)
  );

  // UVM start: vif visible to every component below the test
  timer_report_server rs;

  initial begin
    rs = new();
    uvm_report_server::set_server(rs);   // aligned log columns
    uvm_config_db #(virtual timer_if)::set(null, "uvm_test_top.*", "vif", vif);
    run_test();
  end

endmodule
