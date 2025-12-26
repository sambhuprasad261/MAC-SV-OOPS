// ece593_mul.sv
// Structural multiplier module: performs unsigned multiplication
// of two INPUT_WIDTH-bit operands and produces a pipelined
// OUTPUT_WIDTH-bit result through an output register.
module ece593_mul 
#(
  parameter INPUT_WIDTH  = 8,                      // Bit-width of multiplier inputs
  parameter OUTPUT_WIDTH = 2 * INPUT_WIDTH         // Bit-width of output product
)
(
  input  logic                      clk,      // Clock input
  input  logic                      rst,      // Synchronous reset (active high)
  input  logic [INPUT_WIDTH-1:0]    x2mul,    // Multiplicand input
  input  logic [INPUT_WIDTH-1:0]    w2mul,    // Multiplier input
  output logic [OUTPUT_WIDTH-1:0]   mul2acc   // Final product (pipelined output)
);

  
  // 1) Generate Partial Products (purely combinational logic)
  //    Each row corresponds to one bit of x2mul being ANDed with w2mul.

  logic [OUTPUT_WIDTH-1:0] pp [INPUT_WIDTH-1:0];  // Partial product rows

  genvar i, j;
  generate
    for (i = 0; i < INPUT_WIDTH; i++) begin : gen_pp_i
      // Bitwise AND + left shift encoded by bit position
      for (j = 0; j < INPUT_WIDTH; j++) begin : gen_pp_j
        assign pp[i][j+i] = x2mul[i] & w2mul[j];
      end

      // Zero out bits before current shift offset
      for (j = 0; j < i; j++) begin : zero_lower
        assign pp[i][j] = 1'b0;
      end

      // Zero out bits beyond valid range
      for (j = INPUT_WIDTH + i; j < OUTPUT_WIDTH; j++) begin : zero_upper
        assign pp[i][j] = 1'b0;
      end
    end
  endgenerate

 
  // 2) Add All Partial Products Using Ripple-Carry Adders
  //    Implements an accumulation tree using iterative summation.

  logic [OUTPUT_WIDTH-1:0] pp_sum [INPUT_WIDTH-1:0];  // Accumulated sum per stage

  // First partial product directly passed to stage 0
  assign pp_sum[0] = pp[0];

  // Chain ripple-carry adders for remaining partial sums
  generate
    for (i = 1; i < INPUT_WIDTH; i++) begin : gen_adder_chain
      ripple_carry_adder #(
        .WIDTH(OUTPUT_WIDTH)
      ) adder_inst (
        .a    (pp_sum[i-1]),  // Sum so far
        .b    (pp[i]),        // Next partial product
        .c_in (1'b0),         // No external carry-in
        .sum  (pp_sum[i]),    // Output sum for this stage
        .c_out()              // Ignore final carry-out
      );
    end
  endgenerate

  // Combinational final result of the multiplication
  logic [OUTPUT_WIDTH-1:0] final_product;
  assign final_product = pp_sum[INPUT_WIDTH-1];

  
  // 3) Register the Final Output (mul2acc)
  //    For pipelined MAC integration or synchronization
 
  always_ff @(posedge clk) begin
    if (rst) begin
      mul2acc <= '0;
    end
    else begin
      mul2acc <= final_product;
    end
  end
endmodule


