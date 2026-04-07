module mux2 #(
    parameter int unsigned W = 1
) (
    input logic [W-1:0] a,
    b,
    input logic sel,
    output logic [W-1:0] o
);

  assign o = sel ? b : a;

endmodule
