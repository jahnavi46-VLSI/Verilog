module JK_FF(
  input clock,
  input reset,
  input J,K,
  output reg Q);

  always@(posedge clock) begin
    if(reset) begin
        Q<=1'b0;
    end
    else begin
      case({J,K})
            2'b00 : Q<=Q;
            2'b01 : Q<=1'b0;
            2'b10 : Q<=1'b1;
            2'b11 : Q<=~Q;
            default : Q<=Q;
        
      endcase
    end
      
  end
endmodule
