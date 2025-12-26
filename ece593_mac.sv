
// ece593_mac.sv
// Top-level MAC (Multiply-Accumulate) Module
// Computes: f = f + (x * w)
// - x and w are unsigned 8-bit inputs (parameterized)
// - f is a 16-bit unsigned accumulated output
// - Reset is synchronous and active-high


module ece593_mac 
#(
  parameter INPUT_X_WIDTH  = 8,   // Bit-width of input x
  parameter INPUT_W_WIDTH  = 8,   // Bit-width of input w
  parameter OUTPUT_WIDTH   = 16   // Bit-width of accumulated output f
)
(
  input  logic                      clk,  // Clock signal
  input  logic                      rst,  // Active-high synchronous reset
  input  logic [INPUT_X_WIDTH-1:0]  x,    // Input x operand
  input  logic [INPUT_W_WIDTH-1:0]  w,    // Input w operand
  output logic [OUTPUT_WIDTH-1:0]   f     // Accumulated result output
);

  // Input Registers (Pipeline Stage 1)
  // Stores x and w inputs for synchronization

  logic [INPUT_X_WIDTH-1:0] x2mul;
  logic [INPUT_W_WIDTH-1:0] w2mul;

  always_ff @(posedge clk) begin
    if (rst) begin
      x2mul <= '0;
      w2mul <= '0;
    end
    else begin
      x2mul <= x;
      w2mul <= w;
    end
  end


  // Multiplier Instance (ece593_mul)
  // Computes product of x2mul and w2mul with registered output

  logic [OUTPUT_WIDTH-1:0] mul2acc;

  ece593_mul #(
    .INPUT_WIDTH  (INPUT_X_WIDTH),
    .OUTPUT_WIDTH (OUTPUT_WIDTH)
  ) dut_mul (
    .clk     (clk),
    .rst     (rst),
    .x2mul   (x2mul),
    .w2mul   (w2mul),
    .mul2acc (mul2acc)
  );


  // Accumulator Instance (ece593_acc)
  // Adds multiplier output to previous value of f

  ece593_acc #(
    .OUTPUT_WIDTH (OUTPUT_WIDTH)
  ) dut_acc (
    .clk     (clk),
    .rst     (rst),
    .mul2acc (mul2acc),
    .f       (f)
  );

endmodule


