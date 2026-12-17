module top_module (
    input [7:0] in,
    output reg [3:0] count
);

    integer i;

    always @(*) begin
        count = 4'd0;
        for(i=0;i<=7;i++) begin
            if(in[i]==1) begin
                count = count+1'b1;
            end
        end
    end

endmodule
