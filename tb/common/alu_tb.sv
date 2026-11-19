module alu_tb;
  logic [31:0] a, b, out;
  logic ci, co, zero, ainv, binv;
  logic [1:0] op;

  alu #(
      .W(32)
  ) dut (
      .a(a),
      .b(b),
      .ainv(ainv),
      .binv(binv),
      .ci(ci),
      .op(op),
      .out(out),
      .zero(zero),
      .co(co)
  );

  initial begin
    $dumpfile("waves/tb.vcd");
    $dumpvars(0, alu_tb);

    ci = 0;
    ainv = 0;
    binv = 0;

    a = 51024;
    b = 51024;

    $display("ADD");
    op = 2'b10;
    #10;
    $display("a=%d b=%d out=%d co=%b zero=%b", a, b, out, co, zero);

    $display("SUB");
    ci   = 1;
    binv = 1;
    #10;
    $display("a=%d b=%d out=%d co=%b zero=%b", a, b, out, co, zero);

    $display("LESS");
    op   = 2'b11;
    ci   = 1;
    binv = 1;
    #10;
    $display("a=%d b=%d out=%d", $signed(a), $signed(b), out);
    $finish(0);
  end
endmodule
