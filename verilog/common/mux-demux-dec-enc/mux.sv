module mux #(
    parameter int unsigned N = 2,
    parameter int unsigned W = 32
) (
    input logic [W-1:0] in[N],
    input logic [$clog2(N)-1:0] sel,
    output logic [W-1:0] out
);

  always_comb begin
    out = in[sel];
  end

endmodule
