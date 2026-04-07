module buffer_mem_wb (
    input  logic [31:0] data_in,
    alu_in,
    reg_rd_in,
    output logic [31:0] data_out,
    alu_out,
    reg_rd_out
);

  register buf_data (
      .c(),
      .data_in(data_in),
      .data_out(data_out)
  );

  register buf_alu (
      .c(),
      .data_in(alu_in),
      .data_out(alu_out)
  );

  register buf_reg_rd (
      .c(),
      .data_in(reg_rd_in),
      .data_out(reg_rd_out)
  );

endmodule
