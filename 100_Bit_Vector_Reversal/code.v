module top_module (
        input wire [99:0] in_bus,
    output wire [99:0] out_bus
);
  genvar i;
    generate 
      for(i =0 ;i<=99; i = i+1) begin
        assign out_bus[i] = in_bus[99-i];
      end  
    endgenerate
  

endmodule
