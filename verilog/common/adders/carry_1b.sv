module carry_1b (
    input  logic ci,
    input  logic a,
    b,
    output logic co
);
  logic o0, o1, o2;
  assign o0 = a & ci;
  assign o1 = a & b;
  assign o2 = b & ci;

  assign co = o0 | o1 | o2;

endmodule
