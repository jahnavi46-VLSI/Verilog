module tb( );
   reg [399:0] a;
   reg [399:0] b;
   reg cin;
   wire cout;
   wire [399:0] sum;
   
   top_module dut(
        .a(a),
        .b(b),
        .cin(cin),
        .cout(cout),
        .sum(sum)
        );
        
        initial begin
        a = 400'h5;
        b = 400'h4;
        cin = 1'b0;
        #10;
        a = 400'h5;
        b = 400'h5;
        cin = 1'b1;
        #10;
        a = 400'h10;
        b = 400'h10;
        cin = 1'h0;
        
        #10;
        $finish();
        end
endmodule
