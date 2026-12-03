module tb();
  reg [3:0] I;
  reg [1:0] sel;
  wire y;

  mux_4X1 dut(
    .I(I),
    .sel(sel),
    .y(y)
  );
  
  initial begin
      I= 4'b0101;
      sel = 2'b00;
      #10;
      sel = 2'b01;
      #10;
      sel = 2'b10;
      #10;
      sel = 2'b11;
      #10;
    $finish();
  end
endmodule
