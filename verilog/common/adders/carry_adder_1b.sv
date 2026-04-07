module carry_adder_1b (
    input  logic ci,
    input  logic a,
    b,
    output logic co,
    output logic out
);
  carry_1b carry (
      .ci(ci),
      .a (a),
      .b (b),
      .co(co)
  );

  add_1b add (
      .ci (ci),
      .a  (a),
      .b  (b),
      .out(out)
  );

endmodule
