// UVM testbench file list (make uvm_build), paths relative to sim/.
// RTL, golden model, interface, package (includes every class), top.
// Spec: doc/uvm/timer_uvm_spec.md section 12.2
-timescale 1ns/1ps
-f rtl.f
../tb/tb_timer_top_model.v
../tb/uvm_timer_if.sv
+incdir+../tb
../tb/uvm_timer_pkg.sv
../tb/uvm_tb_top.sv
