module buffer_id_ex (
    input  logic [31:0] pc_in,
    reg1_in,
    reg2_in,
    imm_in,
    alu_control_in,
    reg_rs1_in,
    reg_rs2_in,
    reg_rd_in,
    output logic [31:0] pc_out,
    reg1_out,
    reg2_out,
    imm_out,
    alu_control_out,
    reg_rs1_out,
    reg_rs2_out,
    reg_rd_out
);
  register buf_pc (
      .c(),
      .data_in(pc_in),
      .data_out(pc_out)
  );

  register buf_reg1 (
      .c(),
      .data_in(reg1_in),
      .data_out(reg1_out)
  );

  register buf_reg2 (
      .c(),
      .data_in(reg2_in),
      .data_out(reg2_out)
  );

  register buf_imm (
      .c(),
      .data_in(imm_in),
      .data_out(imm_out)
  );

  register buf_alu_control (
      .c(),
      .data_in(alu_control_in),
      .data_out(alu_control_out)
  );

  register buf_reg_rs1 (
      .c(),
      .data_in(reg_rs1_in),
      .data_out(reg_rs1_out)
  );

  register buf_reg_rs2 (
      .c(),
      .data_in(reg_rs2_in),
      .data_out(reg_rs2_out)
  );

  register buf_reg_rd (
      .c(),
      .data_in(reg_rd_in),
      .data_out(reg_rd_out)
  );

endmodule
