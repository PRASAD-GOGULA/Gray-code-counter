`timescale 1ns/1ps
`include"design.v"
module tb;
    parameter N=4;
    reg clk,res;
    wire [N-1:0]gray_count;
    integer num_count;
    reg [N-1:0]first_pattern;
    gray_code_counter dut(.clk(clk), .res(res), .gray_count(gray_count));
    always #5 clk=~clk;
    initial begin
        clk=0;
        res=1;
        num_count=0;
        repeat(2) @(posedge clk);
        res=0;
        @(posedge clk);
        first_pattern=gray_count;
		forever begin
            @(posedge clk);
            if(gray_count==first_pattern)
                num_count=num_count+1;
        end
    end
    initial begin
        #500;
        $display("Gray code pattern repeated %0d times",num_count);
        $finish;
    end
endmodule

