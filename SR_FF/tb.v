
module tb();
    reg clock,reset,S,R;
    wire Q;
    
    SR_FF dut(
        .clock(clock),
        .reset(reset),
        .S(S),
        .R(R),
        .Q(Q));
    
    initial begin
        clock=1'b0;
    end
    always #5 clock=~clock;
    
    initial begin
        reset=1'b1;
        S=1'b0;
        R=1'b0;
        #10;
        reset=1'b0;
        #10;
        S=1'b0;
        R=1'b0;
        #10;
        S=1'b0;
        R=1'b1;
        #10;
        S=1'b1;
        R=1'b0;
        #10;
        S=1'b1;
        R=1'b1;
        #10;
        $finish();
        
        
    end
    
endmodule
