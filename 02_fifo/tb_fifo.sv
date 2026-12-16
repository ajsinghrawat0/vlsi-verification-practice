module tb_fifo;
  logic clk = 0, rst, wr_en, rd_en, full, empty;
  logic [7:0] din, dout, exp_dout;
  logic [7:0] model[$];          // reference model (scoreboard)
  int errors = 0;

  fifo dut (.*);

  always #5 clk = ~clk;

  task step(input logic w, input logic r);
    bit do_wr, do_rd;
    @(negedge clk);
    wr_en = w; rd_en = r; din = $urandom;
    do_wr = w && (model.size() < 8);
    do_rd = r && (model.size() > 0);
    @(posedge clk); #1;
    if (do_rd) exp_dout = model.pop_front();
    if (do_wr) model.push_back(din);
    if (dout !== exp_dout || full !== (model.size() == 8) || empty !== (model.size() == 0)) begin
      errors++;
      if (errors <= 5)
        $display("FAIL t=%0t dout=%h exp=%h full=%b empty=%b items=%0d",
                 $time, dout, exp_dout, full, empty, model.size());
    end
  endtask

  initial begin
    rst = 1; wr_en = 0; rd_en = 0; din = 0; exp_dout = 0;
    repeat (2) @(posedge clk);
    @(negedge clk) rst = 0;
    repeat (12) step(1, 0);      // fill and try to overflow
    repeat (12) step(0, 1);      // drain and try to underflow
    repeat (300) step($urandom_range(0, 1), $urandom_range(0, 1));
    if (errors == 0) $display("PASS");
    else             $display("FAILED with %0d errors", errors);
    $finish(0);
  end
endmodule
