module alu_1b (
    input logic a,
    b,
    less,
    input logic ci,
    input logic ainv,
    input logic binv,
    input logic [1:0] op,
    output logic co,
    output logic set,
    output logic out
);
  logic aa, bb;
  assign aa = ainv ? !a : a;
  assign bb = binv ? !b : b;

  logic o_and, o_or;
  assign o_and = aa & bb;
  assign o_or  = aa | bb;

  logic o_add_out;

  carry_adder_1b add (
      .ci (ci),
      .a  (aa),
      .b  (bb),
      .co (co),
      .out(o_add_out)
  );

  assign set = o_add_out;

  mux4 mo (
      .d0 (o_and),
      .d1 (o_or),
      .d2 (o_add_out),
      .d3 (less),
      .sel(op),
      .o  (out)
  );

endmodule
