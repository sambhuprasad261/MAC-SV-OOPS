//////////////////////////////////////////////////////////////
// STARTER CODE
// mac_interface.sv - simplified interface for MAC DUT
//
// Author:  Sambhu Prasad Gangapatnam (sambhup@pdx.edu)
// Date:    02-01-2025
//
// Description:
// ------------
// Declares clock, reset, and data ports for the multiply-accumulate unit
//////////////////////////////////////////////////////////////
// Interface definition connecting DUT and testbench signals
// Definition of the DUT?s bus of operands and result
interface mac_if (
  input logic clk,
  input logic rst
);
  logic [7:0] x;
  logic [7:0] w;
  logic [15:0] f;
endinterface

