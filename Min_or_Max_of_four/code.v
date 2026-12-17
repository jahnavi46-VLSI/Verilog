module top_module (
    input [3:0] a,
    input [3:0] b,
    input [3:0] c,
    input [3:0] d,
    output reg [3:0] min_val,
    output reg [3:0] max_val
);

    always @(*) begin
        if(a>=b && a>=c && a>=d)begin
             max_val = a;
        end
        else if (b>=a && b>=c && b>= d) begin
            max_val = b;
        end
        else if (d>=a && d>=b && d>= c) begin
            max_val = d;
        end
        else  begin
            max_val = c;
        end

    end


    always @(*) begin
        if(a<=b && a<=c && a<=d)begin
             min_val = a;
        end
        else if (b<=a && b<=c && b<= d) begin
            min_val = b;
        end
        else if (d<=a && d<=b && d<= c) begin
            min_val = d;
        end
        else  begin
            min_val = c;
        end

    end
endmodule
