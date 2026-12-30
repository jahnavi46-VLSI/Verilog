module mod8counter(
  input clock,
  input reset,
  output reg [2:0] count);

  always@(posedge clock) begin
    if(reset) begin
         count <= 3'b0;
    end
    else begin
         count <= count+1'b1;
    end
  end
