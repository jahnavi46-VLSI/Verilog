module top_module (
        input wire [7:0] in_bus,
    output wire [7:0] out_bus
);

    assign out_bus = {in_bus[3:0],in_bus[7:4]};

endmodule
