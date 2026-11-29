// ============================================================================
// File      : uvm_timer_env.sv (included by uvm_timer_pkg.sv)
// Contents  : class timer_env - apb_agent + timer_scoreboard; agent.ap -> sb
// Spec      : doc/uvm/timer_uvm_spec.md section 9
// ============================================================================

class timer_env extends uvm_env;

  `uvm_component_utils(timer_env)

  apb_agent        agent;
  timer_scoreboard sb;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent = apb_agent::type_id::create("agent", this);
    sb    = timer_scoreboard::type_id::create("sb", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    agent.ap.connect(sb.analysis_export);
  endfunction

endclass
