module add_1b (
    input  logic ci,
    input  logic a,
    b,
    output logic out
);
  logic o0, o1, o2, o3;
  assign o0  = a & !b & !ci;
  assign o1  = !a & b & !ci;
  assign o2  = !a & !b & ci;
  assign o3  = a & b & ci;

  assign out = o0 | o1 | o2 | o3;

endmodule
