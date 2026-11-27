// ============================================================================
// File      : uvm_apb_agent.sv (included by uvm_timer_pkg.sv)
// Contents  : class apb_agent - sequencer, driver, monitor; ap re-exports
//             mon.ap
// Spec      : doc/uvm/timer_uvm_spec.md section 7.3
// ============================================================================

class apb_agent extends uvm_agent;

  `uvm_component_utils(apb_agent)

  apb_sequencer                 sqr;
  apb_driver                    drv;
  apb_monitor                   mon;
  uvm_analysis_port #(apb_item) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO(7.3): ap = new("ap", this);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO(7.3): create sqr, drv, mon with type_id::create(<name>, this)
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // TODO(7.3): drv.seq_item_port.connect(sqr.seq_item_export); mon.ap.connect(ap);
  endfunction

endclass
