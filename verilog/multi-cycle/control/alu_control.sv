module alu_control (
    input  logic [2:0] func3,
    input  logic [6:0] func7,
    input  logic [1:0] alu_op,
    output logic [3:0] out
);
  always_comb begin
    case (alu_op)
      2'b00: begin
        out = 4'b0010;
      end
      2'b01: begin
        out = 4'b0110;
      end
      2'b10: begin
        case (func3)
          3'b000: begin
            if (func7 == 7'b0) begin
              out = 4'b0010;
            end else begin
              out = 4'b0110;
            end
          end
          3'b111: begin
            out = 4'b0000;
          end
          3'b110: begin
            out = 4'b0001;
          end
          default: begin
            // fill in
          end
        endcase
      end
      default: begin
        // fill in
      end
    endcase
  end

endmodule
