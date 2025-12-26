//////////////////////////////////////////////////////////////
// STARTER CODE
// mac_scoreboard.sv - comparison and coverage collector
//
// Author:  Sambhu Prasad Gangapatnam (sambhup@pdx.edu)
// Date:    02-01-2025
//
// Description:
// ------------
// Compares DUT output, logs mismatches, and samples functional coverage
//////////////////////////////////////////////////////////////
// mac_scoreboard.sv


`timescale 1ns/1ps
import mac_pkg::*;

class mac_scoreboard;
  virtual mac_if        vif;
  int                    total_count;
  int                    pass_count;
  int                    fail_count;

  typedef struct {
    bit [7:0] x;
    bit [7:0] w;
    bit       pass;
  } sb_cov_item_t;
  sb_cov_item_t          cov_item;

  covergroup cg @(posedge vif.clk);
    option.per_instance = 1;
    cp_x       : coverpoint cov_item.x {
      bins zero = {8'd0};
      bins max  = {8'hFF};
      bins mid  = {[8'd1:8'd254]};
    }
    cp_w       : coverpoint cov_item.w {
      bins zero = {8'd0};
      bins max  = {8'hFF};
      bins mid  = {[8'd1:8'd254]};
    }
    cp_pass    : coverpoint cov_item.pass {
      bins pass = {1'b1};
      bins fail = {1'b0};
    }
    xw_cross       : cross cp_x, cp_w;
    x_pass_cross   : cross cp_x, cp_pass {
      ignore_bins mid_fail = binsof(cp_x.mid) && binsof(cp_pass.fail);
      ignore_bins max_fail = binsof(cp_x.max) && binsof(cp_pass.fail);
    }
  endgroup

  function new(virtual mac_if vif_i);
    vif         = vif_i;
    total_count = 0;
    pass_count  = 0;
    fail_count  = 0;
    cg          = new();
  endfunction

  task automatic compare(mac_trans tr, bit [15:0] actual);
    bit is_pass;
    total_count++;
    is_pass = (actual === tr.expected);

    if (is_pass) begin
      pass_count++;
      $display("[%0t] [PASS] Scoreboard match   : x=%0d, w=%0d => expected %0d, got %0d",
               $time, tr.x, tr.w, tr.expected, actual);
    end else begin
      fail_count++;
      $display("[%0t] [ERROR] Scoreboard mismatch: x=%0d, w=%0d => expected %0d, got %0d",
               $time, tr.x, tr.w, tr.expected, actual);
    end

    cov_item.x    = tr.x;
    cov_item.w    = tr.w;
    cov_item.pass = is_pass;
    cg.sample();
  endtask

  task report();
    $display("\n[%0t] ==== SCOREBOARD SUMMARY ====", $time);
    $display("[%0t] Transactions Run   : %0d",        $time, total_count);
    $display("[%0t] Transactions Passed: %0d",        $time, pass_count);
    $display("[%0t] Transactions Failed: %0d",        $time, fail_count);
    $display("[%0t] ====================================", $time);
  endtask
endclass : mac_scoreboard

