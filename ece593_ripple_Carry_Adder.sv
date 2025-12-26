
// ripple_carry_adder.sv
// Configurable ripple-carry adder composed of a chain of full adders.
// Adds two WIDTH-bit vectors (a and b) with a carry-in bit.
// Produces a WIDTH-bit sum and a carry-out bit.
module ripple_carry_adder #(
  parameter WIDTH = 16  // Number of bits for input operands
)
(
  input  logic [WIDTH-1:0] a,       // First input operand
  input  logic [WIDTH-1:0] b,       // Second input operand
  input  logic             c_in,    // Carry-in for the least significant bit
  output logic [WIDTH-1:0] sum,     // Resulting sum output
  output logic             c_out    // Carry-out from the most significant bit
);

  // Internal carry chain, indexed from 0 to WIDTH
  logic [WIDTH:0] carry;
  assign carry[0] = c_in;  // Initial carry input

  genvar i;
  generate
    // Instantiate full adders in a loop, one per bit position
    for (i = 0; i < WIDTH; i++) begin : adder_loop
      FA dut_FA (
        .a    (a[i]),         // Bit i of input a
        .b    (b[i]),         // Bit i of input b
        .c_in  (carry[i]),     // Carry-in from previous bit
        .sum  (sum[i]),       // Sum output for bit i
        .c_out (carry[i+1])    // Carry-out to next bit
      );
    end
  endgenerate

  // Final carry-out from the MSB adder
  assign c_out = carry[WIDTH];

endmodule


