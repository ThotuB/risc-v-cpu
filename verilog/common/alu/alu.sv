module alu #(
    parameter int unsigned W = 1
) (
    input logic [W-1:0] a,
    b,
    input logic ci,
    input logic ainv,
    input logic binv,
    input logic [1:0] op,
    output logic co,
    output logic zero,
    output logic [W-1:0] out
);
  wire [  W:0] carry;
  wire [W-1:0] set;
  assign carry[0] = ci;

  genvar i;
  generate
    for (i = 0; i < W; i++) begin : gen_alu
      alu_1b alu_inst (
          .a(a[i]),
          .b(b[i]),
          .less(i == 0 ? set[W-1] : 1'b0),
          .ci(carry[i]),
          .ainv(ainv),
          .binv(binv),
          .op(op),
          .set(set[i]),
          .co(carry[i+1]),
          .out(out[i])
      );
    end
  endgenerate

  assign zero = ~(|out);

  assign co   = carry[W];

endmodule
