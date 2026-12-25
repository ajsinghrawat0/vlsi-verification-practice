module quick_tb;
  reg [3:0] a, b;  wire [7:0] y;
  mult dut(a, b, y);
  initial begin
    a = 2;  b = 3;  #1 $display("2 x 3 = %0d", y);
    a = 5;  b = 5;  #1 $display("5 x 5 = %0d", y);
    a = 10; b = 4;  #1 $display("10 x 4 = %0d", y);
    $finish(0);
  end
endmodule
