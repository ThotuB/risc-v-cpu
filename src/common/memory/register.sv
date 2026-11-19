module register #(
    parameter int unsigned W = 32  // data width
) (
    input logic clk,
    input logic [W-1:0] data,
    output logic [W-1:0] q
);
  genvar i;
  generate
    for (i = 0; i < W; i++) begin : gen_d_ff
      d_ff_1b_neg df (
          .clk(clk),
          .d  (data[i]),
          .q  (q[i])
      );
    end
  endgenerate
endmodule
