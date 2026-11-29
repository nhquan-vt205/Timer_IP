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
    if (!uvm_config_db #(virtual timer_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "virtual interface 'vif' not found in uvm_config_db")
  endfunction

  virtual task run_phase(uvm_phase phase);
    bus_idle();
    vif.drv_cb.dbg_mode <= 1'b0;
    @(vif.drv_cb);                       // initial synchronization
    repeat (2) @(vif.drv_cb);            // power-on reset: 2 more cycles
    vif.drv_cb.sys_rst_n <= 1'b1;
    `uvm_info("DRV", "reset released", UVM_MEDIUM)
    forever begin
      seq_item_port.get_next_item(req);
      `uvm_info("DRV", req.convert2string(), UVM_HIGH)
      case (req.op)
        APB_READ, APB_WRITE: do_xfer(req);
        APB_IDLE:            do_idle(req.cycles);
      endcase
      seq_item_port.item_done();
    end
  endtask

  // One APB transfer followed by one idle cycle
  protected virtual task do_xfer(apb_item it);
    int unsigned n;
    vif.drv_cb.tim_psel    <= 1'b1;      // setup phase
    vif.drv_cb.tim_penable <= 1'b0;
    vif.drv_cb.tim_pwrite  <= (it.op == APB_WRITE);
    vif.drv_cb.tim_paddr   <= it.addr;
    vif.drv_cb.tim_pwdata  <= it.wdata;
    vif.drv_cb.tim_pstrb   <= it.strb;
    @(vif.drv_cb);
    vif.drv_cb.tim_penable <= 1'b1;      // access phase
    n = 0;
    do begin
      @(vif.drv_cb);
      n++;
      if (n > 8) `uvm_fatal("DRV_TIMEOUT", "no tim_pready within 8 access cycles")
    end while (vif.drv_cb.tim_pready !== 1'b1);
    bus_idle();                          // one idle cycle
    @(vif.drv_cb);
  endtask

  // n idle cycles
  protected virtual task do_idle(int unsigned n);
    repeat (n) begin
      bus_idle();
      @(vif.drv_cb);
    end
  endtask

  // Clocking drives of 0 on tim_psel .. tim_pstrb (no wait)
  protected virtual function void bus_idle();
    vif.drv_cb.tim_psel    <= 1'b0;
    vif.drv_cb.tim_penable <= 1'b0;
    vif.drv_cb.tim_pwrite  <= 1'b0;
    vif.drv_cb.tim_paddr   <= '0;
    vif.drv_cb.tim_pwdata  <= '0;
    vif.drv_cb.tim_pstrb   <= '0;
  endfunction

endclass
