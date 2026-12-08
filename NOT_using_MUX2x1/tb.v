module tb();
  reg A;
  wire yout;

  top dut(
    .A(A),
    .yout(yout)
  );

  initial begin
      A = 1'b0;
      #10;
      A = 1'b1;
      #10;
    $finish();
  end

endmodule
