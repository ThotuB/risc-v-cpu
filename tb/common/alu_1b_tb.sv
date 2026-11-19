module alu_1b_tb;
  logic a, b, less, out, co, ainv, binv;
  logic [1:0] op;

  alu_1b dut (
      .a(a),
      .b(b),
      .less(less),
      .ainv(ainv),
      .binv(binv),
      .ci(1'b0),
      .op(op),
      .out(out),
      .co(co)
  );

  task automatic test();
    for (int i = 0; i < 4; i++) begin
      a = i[0];
      b = i[1];
      #10 $display("a=%b b=%b out=%b", a, b, out);
    end
  endtask

  task automatic test_add();
    for (int inv = 0; inv < 4; inv++) begin
      ainv = inv[0];
      binv = inv[1];
      $display("ainv=%b binv=%b", ainv, binv);
      for (int i = 0; i < 4; i++) begin
        a = i[0];
        b = i[1];
        #10;
        $display("a=%b b=%b out=%b co=%b", a, b, out, co);
      end
    end
  endtask

  initial begin
    $dumpfile("waves/tb.vcd");
    $dumpvars(0, alu_1b_tb);

    ainv = 0;
    binv = 0;

    $display("AND");
    op = 2'b00;
    test();

    $display("OR");
    op = 2'b01;
    test();

    $display("ADD");
    op = 2'b10;
    test_add();
    $finish(0);
  end

endmodule
