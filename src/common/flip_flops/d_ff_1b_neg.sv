module d_ff_1b_neg (
    input  logic clk,
    input  logic d,
    output logic q
);
  logic q1;

  d_latch_1b dl1 (
      .clk(clk),
      .d  (d),
      .q  (q1)
  );

  d_latch_1b dl2 (
      .clk(~clk),
      .d  (q1),
      .q  (q)
  );

endmodule
