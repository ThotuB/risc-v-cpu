module cpu;
  logic clk = 0;
  always #10 clk = ~clk;
  always #10 $display("TIME = %0t", $time);

  // INSTRUCTION FETCH
  pc #(
      .W(32)
  ) pc_reg (
      .clk(clk),
      .reset(reset),
      .in(pc_next),
      .out(pc)
  );

  logic [31:0] inst_2_buf, instruction;
  sram #(
      .N(8),
      .W(32)
  ) mem_data (
      .w(c_mem_w),
      .r(c_mem_r),
      .chip(1'b1),
      .address(mem_addr[2:0]),  // TODO: more addrs
      .data_in(asm[pc]),
      .data_out(inst_2_buf)
  );

  // BUFFER IF/ID
  logic [31:0] pc_buf_2_buf;
  buffer_if_id buf_if_id (
      .w(),
      .pc_in(pc),
      .pc_out(pc_buf_2_buf),
      .inst_in(inst_2_buf),
      .inst_out(instruction)
  );

  // INSTRUCTION DECODE
  logic [31:0] reg1_2_buf, reg2_2_buf;
  regs #(
      .N(32),
      .W(32)
  ) registers (
      .w(c_reg_w),
      .read_reg1(instruction[19:15]),
      .read_reg2(instruction[24:20]),
      .write_reg(instruction[11:7]),
      .write_data(),
      .read_data1(reg1_2_buf),
      .read_data2(reg2_2_buf)
  );

  logic [31:0] imm_2_buf;
  imm_gen #(
      .WO(32)
  ) imm_gen (
      .in (instruction),
      .out(imm_2_buf)
  );

  // BUFFER ID/EX
  logic [31:0] pc_2_addr, reg1, reg2, imm, reg_rs1, reg_rs2, reg_rd;
  buffer_id_ex buf_id_ex (
      .pc_in(pc_buf_2_buf),
      .reg1_in(reg1_2_buf),
      .reg2_in(reg2_2_buf),
      .imm_in(imm_2_buf),
      .alu_control_in(instruction[]),  // TODO: add inst
      .reg_rs1_in(instruction),
      .reg_rs2_in(instruction),
      .reg_rd_in(instruction),
      .pc_out(pc_2_addr),
      .reg1_out(reg1),
      .reg2_out(reg2),
      .imm_out(imm),
      .reg_rs1_out(reg_rs1),
      .reg_rs2_out(reg_rs2),
      .reg_rd_out(reg_rd)
  );

  // EXECUTION
  logic [31:0] alu_2_buf;
  alu #(
      .W(32)
  ) alu (
      .a(),
      .b(),
      .ci(),
      .ainv(),
      .binv(),
      .op(),
      .co(),
      .zero(),
      .out(alu_2_buf)
  );

  // BUFFER EX/MEM
  logic [31:0] reg2_mem, alu_calc;
  buffer_ex_mem buf_ex_mem (
      .pc_next_in(pc_next_2_buf),
      .alu_in(alu_2_buf),
      .reg2_in(reg2),
      .reg_rd_in,
      .pc_next_out(pc_next),
      .alu_out(alu_calc),
      .reg2_out(reg2_mem),
      .reg_rd_out
  );

  // MEMORY

  // WRITE BACK

  task automatic load_instructions();
    $display("load - start");
    reset = 1;
    c_inst_r = 0;
    c_inst_w = 0;

    asm = '{
        32'h00f00093,  // addi x1, x0, 15
        32'h01200113,  // addi x2, x0, 18
        32'h002081b3,  // add x3, x1, x2
        32'h00303023,  // sd x3, 0x0(x0) -> oops: sd x3, 0x3(x0) (imm gen issue)
        32'h00303203  // ld x4, 0x3(x0)
    };

    #15;
    reset = 0;
    c_inst_w = 1;

    for (int i = 0; i < 2 * $size(asm) - 1; i++) begin
      #10;
      c_inst_w = ~c_inst_w;
    end

    #10;
    reset = 1;

    #20;
    reset = 0;
    c_inst_r = 1;

    $display("load - end");
  endtask

  task automatic run_instructions();
    for (int i = 0; i < $size(asm); i++) begin
      #20;
    end
    #20;
  endtask

  initial begin
    $dumpfile("tb.vcd");
    $dumpvars(0, cpu);

    load_instructions();

    run_instructions();
    $finish(0);
  end
endmodule
