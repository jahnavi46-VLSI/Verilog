module top_module (
        input wire [31:0] in_bus,
    output wire any_set,
    output wire all_set,
    output wire odd_parity
);
    assign any_set = |(in_bus);
    assign all_set = &(in_bus);
    assign odd_parity = ^(in_bus);
    

endmodule
