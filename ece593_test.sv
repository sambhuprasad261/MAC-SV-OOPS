//////////////////////////////////////////////////////////////
// STARTER CODE
// mac_test.sv - main testbench sequence orchestrator
//
// Author:  Sambhu Prasad Gangapatnam (sambhup@pdx.edu)
// Date:    02-01-2025
//
// Description:
// ------------
// Runs random and directed tests to validate MAC functionality
//////////////////////////////////////////////////////////////
`timescale 1ns/1ps
import mac_pkg::*;

class mac_test;
  mac_env env;

  function new(virtual mac_if vif);
    env = new(vif);
  endfunction

  task run(int num_transactions = 10);
    env.reset();
    $display("(%0t) Reset done, starting test...", $time);
    env.run(num_transactions);
    drive_corner_cases();
    env.report();
  endtask

  task drive_corner_cases();
    mac_trans tr;
    bit [7:0] mids[4] = '{8'd10, 8'd50, 8'd100, 8'd200};

    tr = new();
    tr.x = 8'hFF; tr.w = 8'hFF;
    tr.compute_expected(env.accum);
    env.drv.drive(tr);
    env.mon.check(tr);
    env.sb.compare(tr, env.vif.f);

    foreach (mids[i]) begin
      tr = new(); tr.x = 8'hFF; tr.w = mids[i];
      tr.compute_expected(env.accum);
      env.drv.drive(tr);
      env.mon.check(tr);
      env.sb.compare(tr, env.vif.f);
    end

    foreach (mids[i]) begin
      tr = new(); tr.x = mids[i]; tr.w = 8'hFF;
      tr.compute_expected(env.accum);
      env.drv.drive(tr);
      env.mon.check(tr);
      env.sb.compare(tr, env.vif.f);
    end

    tr = new(); tr.x = 8'd0; tr.w = mids[0];
    tr.compute_expected(env.accum);
    env.drv.drive(tr); env.mon.check(tr); env.sb.compare(tr, env.vif.f);

    tr = new(); tr.x = mids[0]; tr.w = 8'd0;
    tr.compute_expected(env.accum);
    env.drv.drive(tr); env.mon.check(tr); env.sb.compare(tr, env.vif.f);
  endtask

  task report();
    env.report();
  endtask
endclass : mac_test


