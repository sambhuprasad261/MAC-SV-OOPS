//////////////////////////////////////////////////////////////
// STARTER CODE
// mac_generator.sv - transaction producer for MAC environment
//
// Author:  Sambhu Prasad Gangapatnam (sambhup@pdx.edu)
// Date:    02-01-2025
//
// Description:
// ------------
// Generates random MAC transactions and forwards them to the driver
//////////////////////////////////////////////////////////////

`timescale 1ns/1ps
import mac_pkg::*;

class mac_generator;
  mac_driver drv;

  function new(mac_driver drv_i);
    drv = drv_i;
  endfunction

  task run(int num_items, ref bit [15:0] accum);
    mac_trans tr;
    for (int i = 0; i < num_items; i++) begin
      tr = new();
      assert(tr.randomize()) else $fatal("Randomization failed at %0d", i);
      tr.compute_expected(accum);
      drv.drive(tr);
    end
  endtask
endclass

