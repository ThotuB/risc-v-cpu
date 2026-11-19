module sram #(
    parameter int unsigned N = 2,  // number of addresses
    parameter int unsigned W = 32  // data width
) (
    input logic w,
    input logic r,
    input logic chip,
    input logic [$clog2(N)-1:0] address,
    input logic [W-1:0] data_in,
    output logic [W-1:0] data_out
);
  logic [N-1:0] out_dec;

  dec #(
      .N(N)
  ) decode (
      .sel(address),
      .out(out_dec)
  );

  logic [W-1:0] storage[N];

  genvar word_line, bit_line;
  generate
    for (word_line = 0; word_line < N; word_line++) begin : gen_mem_word
      logic w_en, r_en;
      assign w_en = w & out_dec[word_line];
      assign r_en = out_dec[word_line];

      mem #(
          .W(W)
      ) mem_word (
          .w_en(w_en),
          .r_en(r_en),
          .data(data_in),
          .out (storage[word_line])
      );
    end
  endgenerate

  always_comb begin
    data_out = '0;
    for (int i = 0; i < N; i++) begin
      data_out = data_out | storage[i];
    end
    data_out = r ? data_out : '0;
  end

endmodule
