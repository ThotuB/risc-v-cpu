module adder #(
    parameter integer unsigned W = 32
) (
    input  logic [W-1:0] a,
    b,
    output logic [W-1:0] out
);
  logic [W:0] carry;
  assign carry[0] = 1'b0;

  genvar i;
  generate
    for (i = 0; i < W; i++) begin : gen_add
      carry_adder_1b add_inst (
          .a  (a[i]),
          .b  (b[i]),
          .ci (carry[i]),
          .co (carry[i+1]),
          .out(out[i])
      );
    end
  endgenerate
endmodule
