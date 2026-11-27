// ============================================================================
// File      : uvm_apb_monitor.sv (included by uvm_timer_pkg.sv)
// Contents  : class apb_monitor - passive; samples vif.mon_cb every cycle
//             and publishes one NEW apb_item per completed transfer on ap,
//             with the DUT outputs (prdata, pslverr) and the model expected
//             values (exp_prdata, exp_pslverr) of the completing sample
// Spec      : doc/uvm/timer_uvm_spec.md section 7.2
// ============================================================================

class apb_monitor extends uvm_monitor;

  `uvm_component_utils(apb_monitor)

  virtual timer_if              vif;
  uvm_analysis_port #(apb_item) ap;
  int unsigned                  n_xfers;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO(7.2): ap = new("ap", this);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO(7.2): get vif (key "vif"), `uvm_fatal("NOVIF") if missing
  endfunction

  virtual task run_phase(uvm_phase phase);
    // TODO(7.2): forever @(vif.mon_cb): reset -> drop; setup -> new item;
    //            last access (pready) -> capture actual + expected, ap.write
  endtask

  virtual function void report_phase(uvm_phase phase);
    // TODO(7.2): `uvm_info("MON", "<n_xfers> transfers observed", UVM_LOW)
  endfunction

endclass
