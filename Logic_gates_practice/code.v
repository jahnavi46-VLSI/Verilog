module top_module (
        input wire p1a,
    input wire p1b,
    input wire p1c,
    input wire p1d,
    input wire p1e,
    input wire p1f,
    input wire p2a,
    input wire p2b,
    input wire p2c,
    input wire p2d,
    output wire p1y,
    output wire p2y
);

    wire t1,t2,t3,t4;

    assign t1 = (p1a & p1b & p1c);
    assign t2 = (p1d & p1e & p1f);
    assign p1y = (t1 | t2);
    assign t3 = (p2a & p2b);
    assign t4 = (p2c & p2d);
    assign p2y = (t3 | t4);

    

endmodule
