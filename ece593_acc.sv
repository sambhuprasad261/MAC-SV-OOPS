
// Accumulator module used in MAC operation
// Computes: f = f + mul2acc
// Accumulated result is stored across cycles using a register.
// Synchronous active-high reset clears the output.

module ece593_acc
#(
  parameter OUTPUT_WIDTH = 16  // Width of the accumulated output
)
(
  input  logic                     clk,       // System clock
  input  logic                     rst,       // Synchronous reset
  input  logic [OUTPUT_WIDTH-1:0] mul2acc,   // Incoming multiplier result
  output logic [OUTPUT_WIDTH-1:0] f          // Accumulated MAC result
);

  // Internal wires for the adder output and unused carry
  logic [OUTPUT_WIDTH-1:0] acc_sum;  // Result of current accumulation
  logic                    c_out;    // Carry-out from adder (not propagated)

//instaiate the ripple carry adder we need for the adder 
  ripple_carry_adder #(
    .WIDTH(OUTPUT_WIDTH)
  ) adder_inst (
    .a    (f),          // Accumulated value so far
    .b    (mul2acc),    // New product to add
    .c_in (1'b0),       // No carry-in for MAC-style accumulation
    .sum  (acc_sum),    // Resulting accumulated sum
    .c_out(c_out)       // Carry-out (ignored for fixed-width output)
  );

//flip flop which stores the values 
  always_ff @(posedge clk) begin
    if (rst) begin
      f <= '0;
    end
    else begin
      f <= acc_sum;
    end
  end
endmodule


