//////////////////////////////////////////////////////////////
// STARTER CODE
// mac_driver.sv - pipeline-aware interface driver
//
// Author:  Sambhu Prasad Gangapatnam (sambhup@pdx.edu)
// Date:    02-01-2025
//
// Description:
// ------------
// Drives MAC inputs across clock edges using nonblocking assignments
//////////////////////////////////////////////////////////////

import mac_pkg::*;

class mac_driver;
  virtual mac_if vif;

  function new(virtual mac_if vif_i);
    vif = vif_i;
  endfunction

  task drive(mac_trans tr);
    vif.x <= tr.x;
    vif.w <= tr.w;
    @(posedge vif.clk);
    vif.x <= '0;
    vif.w <= '0;
    @(posedge vif.clk);
    @(posedge vif.clk);
  endtask
endclass


