module cpu;
  logic reset;
  logic clk = 0;
  always #10 clk = ~clk;
  always #10 $display("TIME = %0t", $time);

  // reading to instruction mem
  logic [31:0] c_inst_r, c_inst_w;

  // common logic
  logic [31:0] pc, pc_next;
  logic [31:0] asm[5];
  logic [31:0] instruction, data, imm;
  logic [31:0] reg1, reg2;
  logic [31:0] alu_calc;

  // control
  logic
      c_reg_w,
      c_src_pc,
      c_src_alu1,
      c_src_reg,
      c_src_mem_addr,
      c_alu_zero,
      c_mem_r,
      c_mem_w,
      c_buf_inst_w,
      c_buf_data_w;
  logic [1:0] c_alu_op, c_src_alu2;
  logic [3:0] c_alu;

  control control (
      .opcode(instruction[6:0]),
      .src_mem_addr(c_src_mem_addr),
      .mem_r(c_mem_r),
      .mem_w(c_mem_w),
      .src_reg(c_src_reg),
      .buf_inst_w(c_buf_inst_w),
      .reg_w(c_reg_w),
      .src_alu1(c_src_alu1),
      .src_alu2(c_src_alu2),
      .src_pc(c_src_pc),
      .alu_op(c_alu_op)
  );

  alu_control alu_control (
      .alu_op(c_alu_op),
      .func3(instruction[14:12]),
      .func7(instruction[31:25]),
      .out(c_alu)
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

  logic [31:0] mem_addr;
  mux2 #(
      .W(32)
  ) mux_mem_addr (
      .a  (pc),
      .b  (alu_calc),
      .sel(c_src_mem_addr),
      .o  (mem_addr)
  );

  logic [31:0] inst_or_data_2_buf;
  sram #(
      .N(8),
      .W(32)
  ) mem_data (
      .w(c_mem_w),
      .r(c_mem_r),
      .chip(1'b1),
      .address(mem_addr[2:0]),  // TODO: more addrs
      .data_in(asm[pc]),
      .data_out(inst_or_data_2_buf)
  );

  register #(
      .W(32)
  ) buf_inst (
      .clk(c_buf_inst_w),
      .data(inst_or_data_2_buf),
      .q(instruction)
  );

  register #(
      .W(32)
  ) buf_data (
      .clk(c_buf_data_w),
      .data(inst_or_data_2_buf),
      .q(data)
  );

  logic [31:0] reg_data;
  mux2 #(
      .W(32)
  ) mux_reg_data (
      .a  (alu_calc),
      .b  (data),
      .sel(c_src_reg),
      .o  (reg_data)

  );

  logic [31:0] reg1_2_buf, reg2_2_buf;
  logic [31:0] data_2_reg;
  regs #(
      .N(32),
      .W(32)
  ) registers (
      .w(c_reg_w),
      .read_reg1(instruction[19:15]),
      .read_reg2(instruction[24:20]),
      .write_reg(instruction[11:7]),
      .write_data(reg_data),
      .read_data1(reg1_2_buf),
      .read_data2(reg2_2_buf)
  );

  register #(
      .W(32)
  ) buf_reg1 (
      .clk(),
      .data(reg1_2_buf),
      .q(reg1)
  );

  register #(
      .W(32)
  ) buf_reg2 (
      .clk(),
      .data(reg2_2_buf),
      .q(reg2)
  );

  imm_gen #(
      .WO(32)
  ) imm_gen (
      .in (instruction),
      .out(imm)
  );

  logic [31:0] alu_reg1;
  mux2 #(
      .W(32)
  ) mux_alu1 (
      .a  (pc),
      .b  (reg1),
      .sel(c_src_alu1),
      .o  (alu_reg1)
  );

  logic [31:0] alu_reg2;
  mux4 #(
      .W(32)
  ) mux_alu2 (
      .d0 (reg2),
      .d1 ('d4),
      .d2 (imm),
      .d3 ('0),
      .sel(c_src_alu2),
      .o  (alu_reg2)
  );

  logic [31:0] alu_2_buf;
  alu #(
      .W(32)
  ) alu (
      .a(alu_reg1),
      .b(alu_reg2),
      .ci(c_alu[2]),
      .ainv(c_alu[2]),
      .binv(c_alu[3]),
      .op(c_alu[1:0]),
      .co(),
      .zero(c_alu_zero),
      .out(alu_2_buf)
  );

  register #(
      .W(32)
  ) buf_alu (
      .clk(),
      .data(alu_2_buf),
      .q(alu_calc)
  );

  mux2 #(
      .W(32)
  ) mux_pc (
      .a  (alu_2_buf),
      .b  (alu_calc),
      .sel(c_src_pc),
      .o  (pc_next)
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
    $dumpvars(0, cpu);

    load_instructions();

    run_instructions();
    $finish(0);
  end
endmodule
