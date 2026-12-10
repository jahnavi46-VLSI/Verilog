module top_module (
    input [7:0] byte3,
    input [7:0] byte2,
    input [7:0] byte1,
    input [7:0] byte0,
    input [1:0] pattern,
    output [31:0] word,
    output [7:0] repeated
);
    assign word = { byte3,byte2,byte1,byte0};
    assign repeated = {4{pattern}};

endmodule
