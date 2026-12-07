module T_FF(
    input clock,
    input reset,
    input T,
    output reg Q);

  always@(posedge clock) begin
    if(reset) begin
        Q<=1'b0;
    end
    else begin
      if(T) begin
          Q<= ~Q;
      end
      else begin
          Q<= Q;
      end
    end
  end
  
