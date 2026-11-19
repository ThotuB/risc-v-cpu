module dec #(
    parameter int unsigned N = 2
) (
    input logic [$clog2(N)-1:0] sel,
    output logic [N-1:0] out
);

  always_comb begin
    out = '0;
    out[sel] = 1'b1;
  end

endmodule
