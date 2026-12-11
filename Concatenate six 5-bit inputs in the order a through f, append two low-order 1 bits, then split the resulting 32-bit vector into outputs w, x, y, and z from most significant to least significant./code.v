module top_module (
        input wire [4:0] a,
    input wire [4:0] b,
    input wire [4:0] c,
    input wire [4:0] d,
    input wire [4:0] e,
    input wire [4:0] f,
    output wire [7:0] w,
    output wire [7:0] x,
    output wire [7:0] y,
    output wire [7:0] z
);
    wire [29:0]t1;
    wire [31:0]t2;
    assign t1 = {a,b,c,d,e,f};
    assign t2 = {t1,2'b11};
    assign w = {t2[31:24]};
    assign x = {t2[23:16]};
    assign y = {t2[15:8]};
    assign z = {t2[7:0]};



endmodule
