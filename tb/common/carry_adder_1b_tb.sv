
module carry_adder_1b_tb;
  logic a, b, ci, co, out;

  carry_adder_1b dut (
      .a  (a),
      .b  (b),
      .ci (ci),
      .co (co),
      .out(out)
  );

  task automatic test();
    for (int i = 0; i < 8; i++) begin
      a  = i[0];
      b  = i[1];
      ci = i[2];
      #10 $display("a=%b b=%b ci=%b co=%b out=%b", a, b, ci, co, out);
    end
  endtask

  initial begin
    $dumpfile("waves/tb.vcd");
    $dumpvars(0, carry_adder_1b_tb);

    test();
    $finish(0);
  end

endmodule
