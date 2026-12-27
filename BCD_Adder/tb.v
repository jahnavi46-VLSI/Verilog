module tb( );
    reg [7:0] a;
    reg [7:0] b;
    wire [11:0] sum;
    
     top_module dut(
        .a(a),
        .b(b),
        .sum(sum)
        );
        
        initial begin
            a = 8'd2;
            b = 8'd2;
            #10;
            a = 8'd7;
            b = 8'd5;
            #10;
            $finish();
        end
endmodule
