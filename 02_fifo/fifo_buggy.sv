// Practice file: this FIFO has a bug. Find it using the testbench.
module fifo (
  input  logic       clk,
  input  logic       rst,
  input  logic       wr_en,
  input  logic       rd_en,
  input  logic [7:0] din,
  output logic [7:0] dout,
  output logic       full,
  output logic       empty
);
  logic [7:0] mem [0:7];
  logic [3:0] wptr, rptr;   // extra MSB tells full apart from empty

  assign empty = (wptr == rptr);
  assign full  = (wptr[3] != rptr[3]) && (wptr[2:0] == rptr[2:0]);

  always_ff @(posedge clk) begin
    if (rst) begin
      wptr <= 0;
      rptr <= 0;
      dout <= 0;
    end else begin
      if (wr_en) begin
        mem[wptr[2:0]] <= din;
        wptr <= wptr + 1;
      end
      if (rd_en && !empty) begin
        dout <= mem[rptr[2:0]];
        rptr <= rptr + 1;
      end
    end
  end
endmodule
