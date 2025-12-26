//////////////////////////////////////////////////////////////
// STARTER CODE
// mac_transaction.sv - data container for MAC testbench
//
// Author:  Sambhu Prasad Gangapatnam (sambhup@pdx.edu)
// Date:    02-01-2025
//
// Description:
// ------------
// Holds input operands and computes the expected result with wrap-around
//////////////////////////////////////////////////////////////
//Transaction class encapsulating MAC operation

import mac_pkg::*;

class mac_trans;
  rand bit [7:0] x;
  rand bit [7:0] w;
  bit [15:0] expected;

  function void compute_expected(ref bit [15:0] prev_acc);
    bit [31:0] full_sum;
    full_sum  = prev_acc + (x * w);
    prev_acc  = full_sum[15:0];
    expected  = prev_acc;
  endfunction

  function new();
    expected = 16'd0;
  endfunction
endclass

