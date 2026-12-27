module top_module (
        input wire [7:0] a,
    input wire [7:0] b,
    output wire [11:0] sum
);
   wire carry1,carry2;
   wire [5:0]sum1;
   wire [5:0]sum2;
   wire [5:0]correction_sum1;
   wire [5:0]correction_sum2;

   assign sum1 = {2'b00,a[3:0]} + {2'b00,b[3:0]};
   assign correction_sum1 = (sum1>6'd9) ? (sum1 + 6'd6) : sum1;
    assign carry1 = (sum1>6'd9);
    assign sum2 = {2'b00,a[7:4]} + {2'b00,b[7:4]}+ carry1;
    assign correction_sum2 = (sum2>6'd9) ? (sum2 + 6'd6) : sum2;
    assign carry2 = (sum2>6'd9);

    assign sum = {3'b000,carry2,correction_sum2[3:0],correction_sum1[3:0]};


    

endmodule
