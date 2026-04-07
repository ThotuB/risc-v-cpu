module control_buf_mem_wb (
    input  logic [31:0] wb_in,
    output logic [31:0] wb_out
);

  register buf_wb (
      .c(),
      .data_in(wb_in),
      .data_out(wb_out)
  );

endmodule
