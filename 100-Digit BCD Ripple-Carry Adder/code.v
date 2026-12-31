    module top_module (
            input wire [399:0] a,
        input wire [399:0] b,
        input wire cin,
        output reg cout,
        output reg [399:0] sum
    );  
        reg [100:0]carry;
        reg [4:0] sum1;
        reg [4:0] corrected_sum1;
        

        integer i;



        always@(*) begin
            carry[0] = cin;
            for(i=0;i<100;i=i+1) begin
        sum1 = {1'b0,a[4*i +:4]} + {1'b0,b[4*i +:4]} + carry[i];
        corrected_sum1 = (sum1>5'd9) ? (sum1 + 5'd6) : sum1; 
        sum[4*i +: 4] = corrected_sum1[3:0];
        carry[i+1] = (sum1>5'd9);
            
            end
            cout = carry[100];
        end
        

    endmodule
