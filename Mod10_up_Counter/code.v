module Mod10_counter(
    input clock,
    input reset,
    output reg [3:0]count
  );
  
  always@(posedge clock) begin
      if(reset) begin
        count <= 4'b0000;
      end
      else if(count == 4'b1001) begin
        count <= 4'b0000;
      end
      else begin
        count <= count + 1'b1;
      end
  end
endmodule
