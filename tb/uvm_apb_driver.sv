// ============================================================================
// File      : uvm_apb_driver.sv (included by uvm_timer_pkg.sv)
// Contents  : class apb_driver - power-on reset, then drives each item
//             through vif.drv_cb: APB transfer (setup -> access until
//             tim_pready -> one idle cycle) or IDLE cycles
// Spec      : doc/uvm/timer_uvm_spec.md section 7.1 (timing: section 3)
// ============================================================================

class apb_driver extends uvm_driver #(apb_item);

  `uvm_component_utils(apb_driver)

  virtual timer_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO(7.1): get vif from uvm_config_db (key "vif"), `uvm_fatal("NOVIF") if missing
  endfunction

  virtual task run_phase(uvm_phase phase);
    // TODO(7.1): bus idle + dbg_mode 0, initial @(vif.drv_cb), reset 2 cycles, release;
    //            forever get_next_item -> do_xfer / do_idle -> item_done
  endtask

  // One APB transfer followed by one idle cycle
  protected virtual task do_xfer(apb_item it);
    // TODO(7.1): setup, access until tim_pready === 1 (timeout 8), bus_idle, @(vif.drv_cb)
  endtask

  // n idle cycles
  protected virtual task do_idle(int unsigned n);
    // TODO(7.1): repeat (n) begin bus_idle(); @(vif.drv_cb); end
  endtask

  // Clocking drives of 0 on tim_psel .. tim_pstrb (no wait)
  protected virtual function void bus_idle();
    // TODO(7.1)
  endfunction

endclass
