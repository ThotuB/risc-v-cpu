module sram_tb;
  logic write = 0;
  logic [1:0] address;
  logic [1:0] data_in, data_out;

  sram #(
      .N(4),
      .W(2)
  ) registers (
      .w(write),
      .r(1'b1),
      .chip(1'b1),
      .address(address),
      .data_in(data_in),
      .data_out(data_out)
  );

  initial begin
    $dumpfile("waves/tb.vcd");
    $dumpvars(0, sram_tb);

    write   = 0;
    address = 0;
    data_in = 2;

    #10;
    write = 1;
    #10;
    write   = 0;
    data_in = 3;
    address = 1;

    #10;
    write = 1;
    #10;
    write = 0;

    #10;
    address = 0;
    #10;
    address = 1;
    #10;
    $finish;
  end

endmodule
