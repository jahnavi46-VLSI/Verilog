module tb();
  reg [99:0] a,b;
  reg cin;
  wire [99:0] cout,sum;

  top_module Adder(
    .a(a),
    .b(b),
    .cin(cin),
    .cout(cout),
    .sum(sum)
  );

  initial begin
    a = 100'd10;
    b = 100'd10;
    cin = 1'b0;
    #10;
    a = 100'd20;
    b = 100'd20;
    cin = 1'b0;
    #10;
    a = 100'd5;
    b = 100'd5;
    cin = 1'b1;
    #10;
    $finish();
  end
endmodule
  
