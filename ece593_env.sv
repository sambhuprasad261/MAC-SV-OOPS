//////////////////////////////////////////////////////////////
// STARTER CODE
// mac_env.sv - integrated verification environment
//
// Author:  Sambhu Prasad Gangapatnam (sambhup@pdx.edu)
// Date:    02-01-2025
//
// Description:
// ------------
// Encapsulates driver, monitor, and scoreboard into a cohesive unit
//////////////////////////////////////////////////////////////
`timescale 1ns/1ps
import mac_pkg::*;

class mac_env;
  virtual mac_if        vif;
  mac_driver            drv;
  mac_monitor           mon;
  mac_scoreboard        sb;
  bit [15:0]            accum;

  function new(virtual mac_if vif_i);
    vif   = vif_i;
    drv   = new(vif);
    mon   = new(vif);
    sb    = new(vif);
    accum = 16'd0;
  endfunction

  task reset();
  endtask

  task run(int n);
    mac_trans tr;
    for (int i = 0; i < n; i++) begin
      tr = new();
      assert(tr.randomize()) else $fatal("Randomization failed for transaction %0d", i);
      tr.compute_expected(accum);
      drv.drive(tr);
      mon.check(tr);
      sb.compare(tr, vif.f);
    end
  endtask

  task report();
    mon.report();
    sb.report();
  endtask
endclass

