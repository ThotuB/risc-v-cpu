module register #(
    parameter int unsigned W = 32  // data width
) (
    input logic c,
    input logic [W-1:0] data_in,
    output logic [W-1:0] data_out
);
  genvar i;
  generate
    for (i = 0; i < W; i++) begin : gen_d_ff
      d_ff_1b_neg df (
          .clk(c),
          .d  (data_in[i]),
          .q  (data_out[i])
      );
    end
  endgenerate
endmodule
