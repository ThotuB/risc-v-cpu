module alu_8b (
    input logic [7:0] a,
    b,
    input logic ci,
    input logic ainv,
    input logic binv,
    input logic [1:0] op,
    output logic co,
    output logic [7:0] out
);
  wire [8:0] carry;
  wire [7:0] set;
  assign carry[0] = ci;

  genvar i;
  generate
    for (i = 0; i < 8; i++) begin : gen_alu
      alu_1b alu_inst (
          .a(a[i]),
          .b(b[i]),
          .less(i == 0 ? set[7] : 1'b0),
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

  assign co = carry[8];

endmodule
