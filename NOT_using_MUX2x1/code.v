module MUX_2x1(
  input a,b,
  input sel,
  output y);

  assign y = sel ? a : b;
endmodule

module top(
  input A,
  output yout);

  MUX_2x1 M1(
    .a(1'b0),
    .b(1'b1),
    .sel(A),
    .y(yout)
  );
  
  
  
