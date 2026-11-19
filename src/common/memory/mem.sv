module mem #(
    parameter int unsigned W = 32
) (
    input logic w_en,
    input logic r_en,
    input logic [W-1:0] data,
    output logic [W-1:0] out
);
  logic [W-1:0] word;
  generate
    for (genvar bit_line = 0; bit_line < W; bit_line++) begin : gen_mem_bit
      d_latch_1b dl (
          .clk(w_en),
          .d  (data[bit_line]),
          .q  (word[bit_line])
      );
    end
  endgenerate

  assign out = r_en ? word : '0;

endmodule
