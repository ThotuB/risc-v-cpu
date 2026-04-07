module control_buf_id_ex (
    input  logic [31:0] wb_in,
    mem_in,
    ex_in,
    output logic [31:0] wb_out,
    mem_out,
    ex_out
);

  register buf_wb (
      .c(),
      .data_in(wb_in),
      .data_out(wb_out)
  );

  register buf_mem (
      .c(),
      .data_in(mem_in),
      .data_out(mem_out)
  );

  register buf_ex (
      .c(),
      .data_in(ex_in),
      .data_out(ex_out)
  );

endmodule
