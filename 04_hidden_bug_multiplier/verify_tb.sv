module verify_tb;
  reg [3:0] a, b;  wire [7:0] y;
  reg [7:0] expected;
  reg seen [0:255];
  integer i, tests, errors = 0, covered = 0;
  mult dut(a, b, y);
  initial begin
    if (!$value$plusargs("tests=%d", tests)) tests = 100;
    for (i = 0; i < 256; i = i + 1) seen[i] = 0;
    for (i = 0; i < tests; i = i + 1) begin
      a = $urandom;  b = $urandom;  #1;
      expected = a * b;
      if (y !== expected) begin
        errors = errors + 1;
        if (errors == 1)
          $display("FAIL: %0d x %0d  expected %0d  got %0d",
                   a, b, expected, y);
      end
      if (!seen[{a, b}]) covered = covered + 1;
      seen[{a, b}] = 1;
    end
    $display("tests = %0d  errors = %0d", tests, errors);
    $display("coverage = %0d of 256 (%0d%%)", covered, covered * 100 / 256);
    $finish(0);
  end
endmodule
