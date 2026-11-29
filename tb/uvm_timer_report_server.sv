// ============================================================================
// File      : uvm_timer_report_server.sv (included by uvm_timer_pkg.sv)
// Contents  : class timer_report_server - replaces the default UVM message
//             prefix with fixed-width columns so every log line lines up:
//               <severity> <time ns> | <component> | <id> | <message>
//             (file/line dropped). Installed by tb_uvm_top before run_test().
// ============================================================================

class timer_report_server extends uvm_default_report_server;

  function new(string name = "timer_report_server");
    super.new(name);
    $timeformat(-9, 0, " ns", 9);   // %t -> right-aligned "     1270 ns"
  endfunction

  virtual function string compose_report_message(uvm_report_message report_message,
                                                 string report_object_name = "");
    uvm_severity sev = report_message.get_severity();
    if (report_object_name == "")
      report_object_name = report_message.get_report_handler().get_full_name();
    return $sformatf("%-11s %t | %-26s | %-11s | %s",
                     sev.name(), $realtime, report_object_name,
                     report_message.get_id(), report_message.get_message());
  endfunction

endclass
