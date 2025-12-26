//////////////////////////////////////////////////////////////
// STARTER CODE
// tb_ece593_mac.sv - top-level testbench module
//
// Author:  Sambhu Prasad Gangapatnam (sambhup@pdx.edu)
// Date:    02-01-2025
//
// Description:
// ------------
// Instantiates DUT, interface, and invokes the mac_test sequence
//////////////////////////////////////////////////////////////

`timescale 1ns/1ps
import mac_pkg::*;

module tb_ece593_mac;
  logic clk, rst;
  mac_if      mac_if_inst(.clk(clk), .rst(rst));
  ece593_mac  dut(
    .clk(mac_if_inst.clk),
    .rst(mac_if_inst.rst),
    .x  (mac_if_inst.x),
    .w  (mac_if_inst.w),
    .f  (mac_if_inst.f)
  );
  mac_test    test;
  mac_trans   tr;

  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial begin
    rst = 1;
    repeat (2) @(posedge clk);
    rst = 0;

    test = new(mac_if_inst);
    test.run(30);

    tr = new();
    tr.x = 8'd0;
    tr.w = 8'hFF;
    tr.compute_expected(test.env.accum);
    test.env.drv.drive(tr);
    test.env.mon.check(tr);
    test.env.sb.compare(tr, test.env.vif.f);

    $finish;
  end
endmodule

