module regs_tb;
  logic write = 0;
  logic [4:0] write_reg, read_reg1, read_reg2;
  logic [31:0] data_in, data_out1, data_out2;

  regs #(
      .N(32),
      .W(32)
  ) registers (
      .w(write),
      .write_reg(write_reg),
      .read_reg1(read_reg1),
      .read_reg2(read_reg2),
      .write_data(data_in),
      .read_data1(data_out1),
      .read_data2(data_out2)
  );

  initial begin
    $dumpfile("waves/tb.vcd");
    $dumpvars(0, regs_tb);

    write_reg = 5;
    read_reg1 = 5;
    read_reg2 = 6;
    data_in   = 78933;

    #10;
    write = 1;
    #10;
    write = 0;
    $display("data1=%d data2=%d", data_out1, data_out2);

    write_reg = 6;
    data_in   = 423423;

    #10;
    write = 1;
    #10;
    write = 0;
    $display("data1=%d data2=%d", data_out1, data_out2);
    $finish;
  end

endmodule
