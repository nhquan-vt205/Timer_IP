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
  // TODO(12.1): timer_top u_dut (.sys_clk(sys_clk), .sys_rst_n(vif.sys_rst_n), ...);

  // Golden model - inputs = vif pins, outputs -> vif.exp_*
  // TODO(12.1): tb_timer_top_model u_model (.clk_i(sys_clk), .rst_n_i(vif.sys_rst_n), ...);

  // UVM start: vif visible to every component below the test
  initial begin
    uvm_config_db #(virtual timer_if)::set(null, "uvm_test_top.*", "vif", vif);
    run_test();
  end

endmodule
