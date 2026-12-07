module tb():
  reg clock;
  reg reset;
  reg T;
  wire Q;

  T_FF dut(
    .clock(clock),
    .reset(reset),
    .T(T),
    .Q(Q)
  );

  initial begin
    clock = 1'b0;
  end

  always #5 clock = ~clock;

  initial begin
      reset = 1'b1;
      T= 1'b0;
      #10;
      reset = 1'b0;
      #10;
      T=1'b0;
      #10;
      T = 1'b1;
      #10;
     $finish();
  end
