module tb_alu;
  logic [7:0] a, b, y;
  logic [2:0] op;
  logic carry, zero;
  int errors = 0;

  alu dut (.*);

  task check(input logic [7:0] x, input logic [7:0] z, input logic [2:0] o);
    logic [8:0] exp;
    a = x; b = z; op = o; #1;
    case (o)
      0: exp = {1'b0, x} + {1'b0, z};
      1: exp = {(x < z), 8'(x - z)};
      2: exp = {1'b0, x & z};
      3: exp = {1'b0, x | z};
      4: exp = {1'b0, x ^ z};
      5: exp = {1'b0, ~x};
      6: exp = {1'b0, 8'(x << 1)};
      default: exp = {1'b0, x >> 1};
    endcase
    if ({carry, y} !== exp || zero !== (exp[7:0] == 0)) begin
      errors++;
      if (errors <= 5)
        $display("FAIL op=%0d a=%h b=%h got carry=%b y=%h expected carry=%b y=%h",
                 o, x, z, carry, y, exp[8], exp[7:0]);
    end
  endtask

  initial begin
    for (int o = 0; o < 8; o++) begin    // corner cases for every operation
      check(8'h00, 8'h00, o);
      check(8'hFF, 8'h01, o);
      check(8'h01, 8'hFF, o);
      check(8'hFF, 8'hFF, o);
    end
    repeat (500) check($urandom, $urandom, $urandom);
    if (errors == 0) $display("PASS");
    else             $display("FAILED with %0d errors", errors);
    $finish(0);
  end
endmodule
