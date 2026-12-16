module tb_counter;
  logic clk = 0, rst, en;
  logic [3:0] count, expected;
  int errors = 0;

  counter dut (.clk(clk), .rst(rst), .en(en), .count(count));

  always #5 clk = ~clk;

  // Drive on negedge, check just after posedge
  task step(input logic r, input logic e);
    @(negedge clk);
    rst = r; en = e;
    @(posedge clk); #1;
    if (r)      expected = 0;
    else if (e) expected = expected + 1;
    if (count !== expected) begin
      errors++;
      $display("FAIL t=%0t rst=%b en=%b count=%0d expected=%0d", $time, r, e, count, expected);
    end
  endtask

  initial begin
    step(1, 0);                          // reset
    repeat (20) step(0, 1);              // count and wrap around
    repeat (5)  step(0, 0);              // hold
    repeat (100) step($urandom_range(0, 9) == 0, $urandom_range(0, 1));
    if (errors == 0) $display("PASS");
    else             $display("FAILED with %0d errors", errors);
    $finish(0);
  end
endmodule
