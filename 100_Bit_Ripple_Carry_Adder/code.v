module top_module (
        input wire [99:0] a,
    input wire [99:0] b,
    input wire cin,
    output reg [99:0] cout,
    output reg [99:0] sum
);
    reg [100:0]c;
    integer i;



    always@(*) begin
        c[0] = cin;
        for(i = 0; i<=99;i++) begin
            sum[i] = a[i] ^ b[i] ^ c[i];
            c[i+1] = (a[i] & b[i]) | (b[i] & c[i]) | (a[i] & c[i]);
            cout[i] = c[i+1];
        end
       
    end


endmodule
