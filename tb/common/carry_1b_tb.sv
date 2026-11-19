module carry_1b_tb;
  logic a, b, ci, co;

  carry_1b dut (
      .a (a),
      .b (b),
      .ci(ci),
      .co(co)
  );

  task automatic test();
    for (int i = 0; i < 8; i++) begin
      a  = i[0];
      b  = i[1];
      ci = i[2];
      #10 $display("a=%b b=%b ci=%b co=%b", a, b, ci, co);
    end
  endtask

  initial begin
    $dumpfile("waves/tb.vcd");
    $dumpvars(0, carry_1b_tb);

    test();
    $finish(0);
  end

endmodule
