module control (
    input logic [6:0] opcode,
    output logic branch,
    mem_read,
    mem_2_reg,
    mem_write,
    alu_src,
    reg_write,
    output logic [1:0] alu_op
);
  always_comb begin
    case (opcode)
      51: begin : gen_control_r
        alu_src = 0;
        mem_2_reg = 0;
        reg_write = 1;
        mem_read = 0;
        mem_write = 0;
        branch = 0;
        alu_op = 2'b10;
      end
      3: begin : gen_control_load
        alu_src = 1;
        mem_2_reg = 1;
        reg_write = 1;
        mem_read = 1;
        mem_write = 0;
        branch = 0;
        alu_op = 2'b00;
      end
      35: begin : gen_control_store
        alu_src = 1;
        mem_2_reg = 'z;
        reg_write = 0;
        mem_read = 0;
        mem_write = 1;
        branch = 0;
        alu_op = 2'b00;
      end
      99: begin : gen_control_branch
        alu_src = 0;
        mem_2_reg = 'z;
        reg_write = 0;
        mem_read = 0;
        mem_write = 0;
        branch = 1;
        alu_op = 2'b01;
      end
      19: begin : gen_control_addi
        alu_src = 1;
        mem_2_reg = 0;
        reg_write = 1;
        mem_read = 0;
        mem_write = 0;
        branch = 0;
        alu_op = 2'b10;
      end
      default: begin : gen_control_default
        alu_src = 0;
        mem_2_reg = 0;
        reg_write = 0;
        mem_read = 0;
        mem_write = 0;
        branch = 0;
        alu_op = 2'b00;
      end
    endcase
  end
endmodule
