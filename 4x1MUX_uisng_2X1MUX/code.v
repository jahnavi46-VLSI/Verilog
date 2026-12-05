module MUX_2X1(
    input sel,
    input a,b,
    output y);
    
    assign y = sel ? a: b ;
    
endmodule

module top(
    input I0,I1,I2,I3,
    input sel0, sel1,
    output out);
    
    wire y1,y2;
    
    MUX_2X1 M1(
            .a(I0),
            .b(I1),
            .sel(sel0),
            .y(y1)
            );
            
    MUX_2X1 M2(
            .a(I2),
            .b(I3),
            .sel(sel0),
            .y(y2)
            );
            
    MUX_2X1 M3(
            .a(y1),
            .b(y2),
            .sel(sel1),
            .y(out)
            );

  
endmodule
