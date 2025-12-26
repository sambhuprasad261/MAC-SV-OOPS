// full_adder.sv
// One-bit Full Adder implemented using basic logic expressions.
// Takes two input bits and a carry-in, and produces a sum and carry-out.

module FA(
  input  logic a,     // First input bit
  input  logic b,     // Second input bit
  input  logic c_in,   // Carry-in from previous less significant bit
  output logic sum,   // Sum result of the current bit addition
  output logic c_out   // Carry-out to next more significant bit
);

  // Calculate the sum bit using XOR of all three inputs
  // XOR truth table guarantees correct sum output for all binary combinations
  assign sum  = a ^ b ^ c_in;

  // Calculate the carry-out bit
  // Carry is set if any two or more of the inputs are high
  assign c_out = (a & b) | (b & c_in) | (a & c_in);

endmodule


