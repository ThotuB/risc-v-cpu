module imm_gen #(
    parameter int unsigned WO = 32
) (
    input  logic [  31:0] in,
    output logic [WO-1:0] out
);
  assign out = in[31:20];
endmodule
;
