// ============================================================================
// File      : uvm_timer_pkg.sv
// Contents  : package timer_uvm_pkg - constants, apb_op_e, and every class of
//             the UVM testbench (included in dependency order). Included
//             files have no import / macro include of their own.
// Spec      : doc/uvm/timer_uvm_spec.md section 5 (file order: 1.3)
// ============================================================================
`timescale 1ns/1ps

package timer_uvm_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  // Register offsets (register map)
  localparam bit [11:0] ADDR_TCR   = 12'h000;
  localparam bit [11:0] ADDR_TDR0  = 12'h004;
  localparam bit [11:0] ADDR_TDR1  = 12'h008;
  localparam bit [11:0] ADDR_TCMP0 = 12'h00C;
  localparam bit [11:0] ADDR_TCMP1 = 12'h010;
  localparam bit [11:0] ADDR_TIER  = 12'h014;
  localparam bit [11:0] ADDR_TISR  = 12'h018;
  localparam bit [11:0] ADDR_THCSR = 12'h01C;
  localparam bit [11:0] ADDR_RSVD  = 12'h020;   // first reserved address

  // Operation of one apb_item
  typedef enum bit [1:0] {
    APB_READ,
    APB_WRITE,
    APB_IDLE
  } apb_op_e;

  // Classes, in dependency order
  `include "uvm_timer_report_server.sv"
  `include "uvm_apb_item.sv"
  typedef uvm_sequencer #(apb_item) apb_sequencer;
  `include "uvm_apb_driver.sv"
  `include "uvm_apb_monitor.sv"
  `include "uvm_apb_agent.sv"
  `include "uvm_timer_scoreboard.sv"
  `include "uvm_timer_env.sv"
  `include "uvm_timer_seq.sv"
  `include "uvm_timer_test.sv"

endpackage
