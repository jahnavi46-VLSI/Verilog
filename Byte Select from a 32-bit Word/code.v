module top_module (
    input [31:0] word,
    input [1:0] byte_sel,
    output reg [7:0] byte_out
);
    always@(*) begin
    case(byte_sel) 
        2'b00 : byte_out = word[7:0];
        2'b01 : byte_out = word[15:8];
        2'b10 : byte_out = word[23:16];
        2'b11 : byte_out = word[31:24];  
        default : byte_out = 8'b0;
        endcase

    end
   
endmodule
