//////////////////////////////////////////////////////////////
// STARTER CODE
// mac_monitor.sv - output verification agent
//
// Author:  Sambhu Prasad Gangapatnam (sambhup@pdx.edu)
// Date:    02-01-2025
//
// Description:
// ------------
// Captures DUT result, compares to expected, and tracks counts
//////////////////////////////////////////////////////////////

import mac_pkg::*;

class mac_monitor;
  virtual mac_if vif;
  int pass_count = 0, fail_count = 0;

  function new(virtual mac_if vif_i);
    vif = vif_i;
  endfunction

  task check(mac_trans tr);
    @(posedge vif.clk);
    if (vif.f === tr.expected) pass_count++;
    else                       fail_count++;
  endtask

  task report();
    $display("MONITOR: pass=%0d, fail=%0d", pass_count, fail_count);
  endtask
endclass

