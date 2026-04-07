module pc #(
    parameter int unsigned W = 32
) (
    input logic clk,
    input logic reset,
    input logic [W-1:0] in,
    output logic [W-1:0] out
);
  logic [W-1:0] data;
  always_comb begin
    data = reset ? '0 : in;
  end

  generate
    for (genvar i = 0; i < W; i++) begin : gen_pc
      d_ff_1b d_pc_inst (
          .clk(clk),
          .d  (data[i]),
          .q  (out[i])
      );
    end
  endgenerate

endmodule
