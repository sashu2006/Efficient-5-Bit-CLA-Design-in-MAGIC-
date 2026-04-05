`timescale 1ns/1ns

module tb_cla;

    // Inputs
    reg clk;
    reg rst;
    reg [4:0] A; 
    reg [4:0] B;

    // Outputs
    wire s0, s1, s2, s3, s4, c5;
    
    // --- FIX FOR IVERILOG MONITOR ---
    // We create intermediate wires to hold the vectors
    // so we don't have to concatenate inside $monitor
    wire [4:0] sum_out;
    wire [5:0] full_result; 
    
    // Assign the bits to these wires
    assign sum_out = {s4, s3, s2, s1, s0};
    assign full_result = {c5, s4, s3, s2, s1, s0};
    // --------------------------------

    // Instantiate the Unit Under Test (UUT)
    cla uut (
        .da0(A[0]), .da1(A[1]), .da2(A[2]), .da3(A[3]), .da4(A[4]), 
        .db0(B[0]), .db1(B[1]), .db2(B[2]), .db3(B[3]), .db4(B[4]), 
        .clk(clk), 
        .rst(rst), 
        .s0_out(s0), .s1_out(s1), .s2_out(s2), .s3_out(s3), .s4_out(s4), 
        .c5_out(c5)
    );

    // Clock Generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test Sequence
    initial begin
        $dumpfile("cla_waves.vcd");
        $dumpvars(0, tb_cla);

        // 1. Initialize
        A = 0; B = 0; rst = 1;
        
        #15;
        rst = 0;

        // Test Case 1: 0 + 0
        @(posedge clk);
        A = 5'd0; B = 5'd0;
        
        // Test Case 2: 5 + 5
        @(posedge clk);
        A = 5'd5; B = 5'd5;

        // Test Case 3: 31 + 1 (Overflow test)
        @(posedge clk);
        A = 5'd31; B = 5'd1;

        // Test Case 4: 10 + 20
        @(posedge clk);
        A = 5'd10; B = 5'd20;

        // Test Case 5: 15 + 15
        @(posedge clk);
        A = 5'd15; B = 5'd15;

        #20;
        $finish;
    end

    // Monitor the results
    initial begin
        // NOW USING SIMPLE WIRES 'sum_out' instead of {s4..s0}
        $monitor("Time=%0t | A=%d B=%d | Sum=%d Carry=%d | FullResult=%d", 
                 $time, A, B, sum_out, c5, full_result);
    end

endmodule