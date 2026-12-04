module tb( );
    reg J,K,clock,reset;
    wire Q;
    
    JK_FF dut(
        .clock(clock),
        .reset(reset),
        .J(J),
        .K(K),
        .Q(Q));
        
   initial begin
        clock=1'b0;
   end
   
   always #5 clock=~clock;
    
    initial begin
        reset=1'b1;
        J=1'b0;
        K=1'b0;
        #10;
        reset=1'b0;
        #10;
        J=1'b0;
        K=1'b0;
        #10;
        J=1'b0;
        K=1'b1;
        #10;
        J=1'b1;
        K=1'b0;
        #10;
        J=1'b1;
        K=1'b1;
        #10;
        $finish();
        
    
    end

endmodule
  
