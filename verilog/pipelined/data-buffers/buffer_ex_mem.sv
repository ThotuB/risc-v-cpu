module buffer_ex_mem (
    input  logic [31:0] pc_next_in,
    alu_in,
    reg2_in,
    reg_rd_in,
    output logic [31:0] pc_next_out,
    alu_out,
    reg2_out,
    reg_rd_out
);

  register buf_pc_next (
      .c(),
      .data_in(pc_next_in),
      .data_out(pc_next_out)
  );

  register buf_alu (
      .c(),
      .data_in(alu_in),
      .data_out(alu_out)
  );

  register buf_reg2 (
      .c(),
      .data_in(reg2_in),
      .data_out(reg2_out)
  );

  register buf_reg_rd (
      .c(),
      .data_in(reg_rd_in),
      .data_out(reg_rd_out)
  );

endmodule
