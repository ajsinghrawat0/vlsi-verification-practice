module mult(input [3:0] a, b, output reg [7:0] y);
  reg [7:0] table_mem [0:255];
  initial $readmemh("table.hex", table_mem);
  always @(*) y = table_mem[{a, b}];
endmodule
