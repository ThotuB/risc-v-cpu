module buffer_if_id (
    input logic w,
    input logic [31:0] pc_in,
    inst_in,
    output logic [31:0] pc_out,
    inst_out
);
  register buf_pc (
      .c(w),
      .data(pc_in),
      .out(pc_out)
  );

  register buf_inst (
      .c(w),
      .data(inst_in),
      .out(inst_out)
  );

endmodule
