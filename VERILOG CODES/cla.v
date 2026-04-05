`timescale 1ns/1ns

module D_flop(d,clk,rst,q);
    input d,clk,rst;
    output reg q;
    
    always @(posedge clk or posedge rst) begin 
        if(rst) begin
            q <= 1'b0;
        end
        else begin
            q <= d;
        end
    end
endmodule 

module cla(da0,da1,da2,da3,da4,db0,db1,db2,db3,db4,clk,rst,s0_out,s1_out,s2_out,s3_out,s4_out,c5_out);
    input da0,da1,da2,da3,da4,db0,db1,db2,db3,db4,clk,rst;
    output s0_out,s1_out,s2_out,s3_out,s4_out,c5_out;
    
    wire a0,a1,a2,a3,a4;
    wire b0,b1,b2,b3,b4;
    wire g0_bar,g1_bar,g2_bar,g3_bar,g4_bar;
    wire p0_bar,p1_bar,p2_bar,p3_bar,p4_bar;
    wire p0,p1,p2,p3,p4;
    wire C1,C2,C3,C4,C5;
    wire s0,s1,s2,s3,s4;

    // Input Flops
    D_flop d0(da0,clk,rst,a0);
    D_flop d1(da1,clk,rst,a1);
    D_flop d2(da2,clk,rst,a2);
    D_flop d3(da3,clk,rst,a3);
    D_flop d4(da4,clk,rst,a4);
    D_flop d5(db0,clk,rst,b0);
    D_flop d6(db1,clk,rst,b1);
    D_flop d7(db2,clk,rst,b2);
    D_flop d8(db3,clk,rst,b3);
    D_flop d9(db4,clk,rst,b4);

    // Gi's for sum block
    assign g0_bar = ~(a0&b0);
    assign g1_bar = ~(a1&b1);
    assign g2_bar = ~(a2&b2);
    assign g3_bar = ~(a3&b3);
    assign g4_bar = ~(a4&b4);

    // Pi's for carry (the NOR wala)
    assign p0_bar = ~(a0 | b0);
    assign p1_bar = ~(a1 | b1);
    assign p2_bar = ~(a2 | b2);
    assign p3_bar = ~(a3 | b3);
    assign p4_bar = ~(a4 | b4);

    // Pi's for sum
    assign p0 = (a0&(~b0)) | ((~a0)&b0); 
    assign p1 = (a1&(~b1)) | ((~a1)&b1); 
    assign p2 = (a2&(~b2)) | ((~a2)&b2); 
    assign p3 = (a3&(~b3)) | ((~a3)&b3); 
    assign p4 = (a4&(~b4)) | ((~a4)&b4); 

    //Carry block
    assign C1 = ~(g0_bar);
    assign C2 = ~(g1_bar & (p1_bar | g0_bar));
    assign C3 = ~(g2_bar & (p2_bar | g1_bar)) | (~(p1_bar | p2_bar) & (~g0_bar));
    assign C4 = ~(g3_bar & (p3_bar | g2_bar)) | (~(p3_bar | p2_bar)) & (~(g1_bar) & (p1_bar | g0_bar));
    assign C5 = ~(g4_bar & (p4_bar | g3_bar)) | (~(p4_bar | p3_bar) & (~(g2_bar & (p2_bar | g1_bar)) | (~(p1_bar | p2_bar) & (~g0_bar))));


    // Sum block
    assign s0 = p0;
    assign s1 = (p1 & (~C1)) | ((~p1) & C1);
    assign s2 = (p2 & (~C2)) | ((~p2) & C2);
    assign s3 = (p3 & (~C3)) | ((~p3) & C3);
    assign s4 = (p4 & (~C4)) | ((~p4) & C4);

    // Final out flops
    D_flop d10(s0,clk,rst,s0_out);
    D_flop d11(s1,clk,rst,s1_out);
    D_flop d12(s2,clk,rst,s2_out);
    D_flop d13(s3,clk,rst,s3_out);
    D_flop d14(s4,clk,rst,s4_out);
    D_flop d15(C5,clk,rst,c5_out);

endmodule