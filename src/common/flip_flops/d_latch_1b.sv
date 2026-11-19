module d_latch_1b (
    input  logic clk,
    input  logic d,
    output logic q
);
  // logic oc, od;
  // assign oc = clk & ~d;
  // assign od = clk & d;
  //
  // logic q_inv;
  // assign q = ~(q_inv | oc);
  // assign q_inv = ~(q | od);

  always_latch begin
    if (clk) begin
      q <= d;
    end
  end

endmodule
