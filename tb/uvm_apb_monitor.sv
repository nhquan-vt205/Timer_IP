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
    ap = new("ap", this);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db #(virtual timer_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "virtual interface 'vif' not found in uvm_config_db")
  endfunction

  virtual task run_phase(uvm_phase phase);
    apb_item tr;
    forever begin
      @(vif.mon_cb);
      if (vif.mon_cb.sys_rst_n !== 1'b1) begin
        tr = null;
        continue;
      end
      if (vif.mon_cb.tim_psel === 1'b1 && vif.mon_cb.tim_penable === 1'b0) begin
        tr       = apb_item::type_id::create("tr");
        tr.op    = vif.mon_cb.tim_pwrite ? APB_WRITE : APB_READ;
        tr.addr  = vif.mon_cb.tim_paddr;
        tr.wdata = vif.mon_cb.tim_pwdata;
        tr.strb  = vif.mon_cb.tim_pstrb;
      end
      else if (tr != null && vif.mon_cb.tim_psel === 1'b1 && vif.mon_cb.tim_penable === 1'b1
               && vif.mon_cb.tim_pready === 1'b1) begin
        tr.prdata      = vif.mon_cb.tim_prdata;
        tr.pslverr     = vif.mon_cb.tim_pslverr;
        tr.exp_prdata  = vif.mon_cb.exp_prdata;
        tr.exp_pslverr = vif.mon_cb.exp_pslverr;
        `uvm_info("MON", tr.convert2string(), UVM_MEDIUM)
        ap.write(tr);
        n_xfers++;
        tr = null;
      end
    end
  endtask

  virtual function void report_phase(uvm_phase phase);
    `uvm_info("MON", $sformatf("%0d transfers observed", n_xfers), UVM_LOW)
  endfunction

endclass
