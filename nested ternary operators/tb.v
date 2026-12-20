module tb();
  reg [1:0] sel;
  reg a,b,c,d;
  wire out;

  top_module dut(
    .sel(sel),
    .a(a),
    .b(b),
    .c(c),
    .d(d),
    .out(out)
  );

  initial begin
    sel = 2'b00;
    a = 1'b1;
    b = 1'b1;
    c = 1'b1;
    d = 1'b1;
    #10;
    sel = 2'b01;
    a = 1'b1;
    b = 1'b0;
    c = 1'b1;
    d = 1'b1;
    #10;
    sel = 2'b10;
    a = 1'b1;
    b = 1'b1;
    c = 1'b1;
    d = 1'b1;
    #10;
    sel = 2'b11;
    a = 1'b1;
    b = 1'b1;
    c = 1'b1;
    d = 1'b0;
    #10;
    $finish();
    
  end
endmodule

  
