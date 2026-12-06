module SR_FF(clock,reset,S,R,Q);
    input S,R,clock,reset;
    output reg Q;
    
    always@(posedge clock) begin
        if(reset) begin
            Q<=1'b0;
        end
        else begin
            case ({S,R})
            2'b00: Q<=Q;
            2'b01: Q<=1'b0;
            2'b10: Q<=1'b1;
            2'b11: Q<=1'bx;
        endcase
        
        end
    end
    
endmodule
