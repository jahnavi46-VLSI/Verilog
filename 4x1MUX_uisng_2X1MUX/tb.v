
module tb( );
 reg I0,I1,I2,I3;
 reg sel0,sel1;
 wire out;
 
 top dut(
        .I0(I0),
        .I1(I1),
        .I2(I2),
        .I3(I3),
        .sel0(sel0),
        .sel1(sel1),
        .out(out)
        );
        
        initial begin
        sel0 = 1'b0;
        sel1 = 1'b0;
        I0 = 1'b1;
        I1 = 1'b1;
        I2 = 1'b1;
        I3 = 1'b1;
        #10;

        sel0 = 1'b0;
        sel1 = 1'b1;
        I0 = 1'b1;
        I1 = 1'b1;
        I2 = 1'b1;
        I3 = 1'b1;
        
        #10;

        #10;
        sel0 = 1'b1;
        sel1 = 1'b0;
        I0 = 1'b1;
        I1 = 1'b1;
        I2 = 1'b1;
        I3 = 1'b1;
        #10;

        #10;
        sel0 = 1'b1;
        sel1 = 1'b1;
        I0 = 1'b1;
        I1 = 1'b1;
        I2 = 1'b1;
        I3 = 1'b1;
        #10;

        $finish();
  end
endmodule
        
