
module top_module (
        input wire [7:0] a,
    input wire [7:0] b,
    input wire [7:0] c,
    input wire [7:0] d,
    input wire [1:0] sel,
    output wire [7:0] y
);
    always@(*)begin
        case(sel) 
            2'b00 : y = a;
            2'b01 : y = b;
            2'b10 : y = c;
            2'b11 : y = d;
        endcase
    end
 

endmodule
