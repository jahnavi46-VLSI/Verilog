module tb( );
    reg clock;
    reg reset;
    wire [3:0] count;
    
    counter_sync counter(
        .clock(clock),
        .reset(reset),
        .count(count)
        );
        
        initial begin
            clock = 1'b0;
            #5;
            forever #5 clock = ~clock;
        end
       
        
        initial begin
            reset = 1'b1;
           #12;
           reset = 1'b0;
           #100;
           $finish();
   
        end
endmodule
