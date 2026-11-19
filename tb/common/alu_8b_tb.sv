module alu_8b_tb;
  logic [7:0] a, b, out;
  logic ci, co, ainv, binv;
  logic [1:0] op;

  alu_8b dut (
      .a(a),
      .b(b),
      .ainv(ainv),
      .binv(binv),
      .ci(ci),
      .op(op),
      .out(out),
      .co(co)
  );

  initial begin
    $dumpfile("waves/tb.vcd");
    $dumpvars(0, alu_8b_tb);

    ci   = 0;
    ainv = 0;
    binv = 0;

    $display("AND");
    op = 2'b00;
    a  = 8'b0100_1100;
    b  = 8'b0000_1110;
    #10;
    $display("a=%b b=%b out=%b", a, b, out);

    $display("OR");
    op = 2'b01;
    #10;
    $display("a=%b b=%b out=%b", a, b, out);

    $display("ADD");
    op = 2'b10;
    #10;
    $display("a=%d b=%d out=%d co=%b", a, b, out, co);

    $display("LESS");
    op   = 2'b11;
    ci   = 1;
    binv = 1;
    #10;
    $display("a=%d b=%d out=%d", $signed(a), $signed(b), out);
    $finish(0);
  end
endmodule
