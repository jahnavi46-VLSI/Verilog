module tb();
  reg clock,reset;
  wire [2:0] count;

  mod8counter dut( 
    .clock(clock),
    .reset(reset),
    .count(count)
  );
   initial begin
     clock = 1'b0;
     #5;
     forever #5 clock = ~ clock;
   end
  initial begin
     reset= 1'b1;
     #12;
     reset = 1'b0;
    #100;
    $finish();
    
  end
