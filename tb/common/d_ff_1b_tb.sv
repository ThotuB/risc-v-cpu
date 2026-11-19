module d_ff_1b_tb;
  logic d = 0, clk = 0;
  logic q;

  d_ff_1b_neg dff (
      .d  (d),
      .clk(clk),
      .q  (q)
  );

  always #5 clk = ~clk;
  always #7 d = ~d;

  initial begin
    $dumpfile("waves/tb.vcd");
    $dumpvars(0, d_ff_1b_tb);

    repeat (10) @(posedge clk);
    $finish;
  end

endmodule
