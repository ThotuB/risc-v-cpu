module d_ff_tb;
  logic [31:0] d = 0;
  logic clk = 0;
  logic [31:0] q;

  d_ff dff (
      .data(d),
      .clk(clk),
      .q(q)
  );

  always #5 clk = ~clk;
  always #7 d = ~d;

  initial begin
    $dumpfile("waves/tb.vcd");
    $dumpvars(0, d_ff_tb);

    repeat (10) @(posedge clk);
    $finish;
  end

endmodule
