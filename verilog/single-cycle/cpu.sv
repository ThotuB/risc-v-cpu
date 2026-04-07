module cpu_single;
  logic reset;
  logic clk = 0;
  always #10 clk = ~clk;
  always #10 $display("TIME = %0t", $time);

  logic [31:0] pc, pc_next;
  logic [31:0] asm[5];
  logic [31:0] instruction;

  // control
  logic
      c_reg_w,
      c_src_pc,
      c_src_alu,
      c_src_mem,
      c_mem_r,
      c_mem_w,
      c_branch,
      c_alu_zero,
      c_inst_w,
      c_inst_r;
  logic [1:0] c_alu_op;

  control control (
      .opcode(instruction[6:0]),
      .alu_src(c_src_alu),
      .mem_2_reg(c_src_mem),
      .reg_write(c_reg_w),
      .mem_read(c_mem_r),
      .mem_write(c_mem_w),
      .branch(c_branch),
      .alu_op(c_alu_op)
  );

  logic [3:0] c_alu_out;
  alu_control alu_control (
      .alu_op(c_alu_op),
      .func3(instruction[14:12]),
      .func7(instruction[31:25]),
      .out(c_alu_out)
  );

  // datapath
  pc #(
      .W(32)
  ) pc_reg (
      .clk(clk),
      .reset(reset),
      .in(pc_next),
      .out(pc)
  );

  logic [31:0] pc_plus_4;
  adder #(
      .W(32)
  ) pc_adder1 (
      .a(pc),
      .b(1),  // change after making instructions 1 byte
      .out(pc_plus_4)
  );

  logic [31:0] imm, imm_sl, pc_plus_offset;
  adder #(
      .W(32)
  ) pc_adder2 (
      .a  (pc),
      .b  (imm),
      .out(pc_plus_offset)
  );

  always_comb begin
    c_src_pc = c_branch & c_alu_zero;
  end

  mux2 #(
      .W(32)
  ) mux_pc (
      .a  (pc_plus_4),
      .b  (pc_plus_offset),
      .sel(c_src_pc),
      .o  (pc_next)
  );

  logic [31:0] asm_inst;
  sram #(
      .N(8),
      .W(32)
  ) mem_instructions (
      .w(c_inst_w),
      .r(c_inst_r),
      .chip(1'b1),
      .address(pc[2:0]),  // change after more inst addresses added
      .data_in(asm[pc]),
      .data_out(instruction)
  );

  logic [31:0] reg1, reg2;
  logic [31:0] data_2_reg;
  regs #(
      .N(32),
      .W(32)
  ) registers (
      .w(c_reg_w),
      .read_reg1(instruction[19:15]),
      .read_reg2(instruction[24:20]),
      .write_reg(instruction[11:7]),
      .write_data(data_2_reg),
      .read_data1(reg1),
      .read_data2(reg2)
  );

  imm_gen #(
      .WO(32)
  ) imm_gen (
      .in (instruction),
      .out(imm)
  );

  logic [31:0] alu_reg2;
  mux2 #(
      .W(32)
  ) mux_alu (
      .a  (reg2),
      .b  (imm),
      .sel(c_src_alu),
      .o  (alu_reg2)
  );

  logic [31:0] alu_out;
  alu #(
      .W(32)
  ) alu (
      .a(reg1),
      .b(alu_reg2),
      .ci(c_alu_out[2]),
      .ainv(c_alu_out[2]),
      .binv(c_alu_out[3]),
      .op(c_alu_out[1:0]),
      .co(),
      .zero(c_alu_zero),
      .out(alu_out)
  );

  logic [31:0] mem_out;
  sram #(
      .N(32),
      .W(32)
  ) mem_data (
      .w(c_mem_w),
      .r(c_mem_r),
      .chip(1'b1),
      .address(alu_out[4:0]),  // change after more mem addresses added
      .data_in(reg2),
      .data_out(mem_out)
  );

  // muxes
  mux2 #(
      .W(32)
  ) mux_data (
      .a  (alu_out),
      .b  (mem_out),
      .sel(c_src_mem),
      .o  (data_2_reg)
  );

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
    $dumpvars(0, cpu_single);

    load_instructions();

    run_instructions();
    $finish(0);
  end
endmodule
