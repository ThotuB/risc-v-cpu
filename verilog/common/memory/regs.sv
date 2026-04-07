module regs #(
    parameter int unsigned N = 2,  // number of registers
    parameter int unsigned W = 32  // register width
) (
    input logic w,
    input logic [$clog2(N)-1:0] write_reg,
    input logic [$clog2(N)-1:0] read_reg1,
    input logic [$clog2(N)-1:0] read_reg2,
    input logic [W-1:0] write_data,
    output logic [W-1:0] read_data1,
    output logic [W-1:0] read_data2
);
  logic [N-1:0] out_dec;

  dec #(
      .N(N)
  ) decode (
      .sel(write_reg),
      .out(out_dec)
  );

  logic [W-1:0] registers[N];

  genvar i;
  generate
    for (i = 0; i < N; i++) begin : gen_regs
      logic clk_i;
      assign clk_i = w & out_dec[i];

      logic [W-1:0] register;
      register #(
          .W(W)
      ) reg_inst (
          .c(clk_i),
          .data_in(write_data),
          .data_out(register)
      );

      assign registers[i] = (i == 0) ? '0 : register;
    end
  endgenerate

  mux #(
      .N(N),
      .W(W)
  ) mux1 (
      .in (registers),
      .sel(read_reg1),
      .out(read_data1)
  );

  mux #(
      .N(N),
      .W(W)
  ) mux2 (
      .in (registers),
      .sel(read_reg2),
      .out(read_data2)
  );
endmodule
