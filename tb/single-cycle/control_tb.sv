module control_tb;
  logic [6:0] opcode;
  logic alu_src, mem_2_reg, reg_write, mem_read, mem_write, branch;
  logic [1:0] alu_op;

  control dut (
      .opcode(opcode),
      .alu_src(alu_src),
      .mem_2_reg(mem_2_reg),
      .reg_write(reg_write),
      .mem_read(mem_read),
      .mem_write(mem_write),
      .branch(branch),
      .alu_op(alu_op)
  );

  initial begin
    $dumpfile("waves/tb.vcd");
    $dumpvars(0, control_tb);

    opcode = 51;
    #10;
    $display("%d %b %b %b %b %b %b %b", opcode, alu_src, mem_2_reg, reg_write, mem_read, mem_write,
             branch, alu_op);

    opcode = 3;
    #10;
    $display("%d %b %b %b %b %b %b %b", opcode, alu_src, mem_2_reg, reg_write, mem_read, mem_write,
             branch, alu_op);

    opcode = 35;
    #10;
    $display("%d %b %b %b %b %b %b %b", opcode, alu_src, mem_2_reg, reg_write, mem_read, mem_write,
             branch, alu_op);

    opcode = 99;
    #10;
    $display("%d %b %b %b %b %b %b %b", opcode, alu_src, mem_2_reg, reg_write, mem_read, mem_write,
             branch, alu_op);

    opcode = 1;
    #10;
    $display("%d %b %b %b %b %b %b %b", opcode, alu_src, mem_2_reg, reg_write, mem_read, mem_write,
             branch, alu_op);

    $finish(0);
  end
endmodule
