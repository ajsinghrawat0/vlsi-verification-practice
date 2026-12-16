// Practice file: this ALU has a bug. Find it using the testbench.
module alu (
  input  logic [7:0] a,
  input  logic [7:0] b,
  input  logic [2:0] op,
  output logic [7:0] y,
  output logic       carry,
  output logic       zero
);
  always_comb begin
    carry = 1'b0;
    case (op)
      3'd0:    {carry, y} = a + b;   // add
      3'd1:    y = a - b;            // subtract, carry = borrow
      3'd2:    y = a & b;
      3'd3:    y = a | b;
      3'd4:    y = a ^ b;
      3'd5:    y = ~a;
      3'd6:    y = a << 1;
      default: y = a >> 1;
    endcase
  end
  assign zero = (y == 8'd0);
endmodule
