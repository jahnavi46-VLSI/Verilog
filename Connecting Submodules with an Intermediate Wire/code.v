module mod_a (
    input in,
    output out
);
    assign out = ~in;
endmodule

module top_module (
    input in,
    output out
);
    wire t ;

        mod_a G1(
            .in(in),
            .out(t)
        );

        mod_a G2(
            .in(t),
            .out(out)
        );

  

endmodule
