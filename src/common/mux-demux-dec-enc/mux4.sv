module mux4 #(
    parameter int unsigned W = 1
) (
    input  logic [W-1:0] d0,
    d1,
    d2,
    d3,
    input  logic [  1:0] sel,
    output logic [W-1:0] o
);

  logic o0, o1;

  mux2 #(
      .W(W)
  ) m0 (
      .a  (d0),
      .b  (d1),
      .sel(sel[0]),
      .o  (o0)
  );
  mux2 #(
      .W(W)
  ) m1 (
      .a  (d2),
      .b  (d3),
      .sel(sel[0]),
      .o  (o1)
  );

  mux2 #(
      .W(W)
  ) m (
      .a  (o0),
      .b  (o1),
      .sel(sel[1]),
      .o  (o)
  );

endmodule
