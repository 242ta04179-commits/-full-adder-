`timescale 1ns/1ps

module full_adder_tb;

reg A;
reg B;
reg Cin;

wire Sum;
wire Cout;

full_adder uut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin

    $dumpfile("full_adder.vcd");
    $dumpvars(0, full_adder_tb);

    $monitor("Time=%0t | A=%b | B=%b | Cin=%b | Sum=%b | Cout=%b",
             $time, A, B, Cin, Sum, Cout);

    // Test case 1
    A = 0; B = 0; Cin = 0;
    #10;

    // Test case 2
    A = 0; B = 0; Cin = 1;
    #10;

    // Test case 3
    A = 0; B = 1; Cin = 0;
    #10;

    // Test case 4
    A = 0; B = 1; Cin = 1;
    #10;

    // Test case 5
    A = 1; B = 0; Cin = 0;
    #10;

    // Test case 6
    A = 1; B = 0; Cin = 1;
    #10;

    // Test case 7
    A = 1; B = 1; Cin = 0;
    #10;

    // Test case 8
    A = 1; B = 1; Cin = 1;
    #10;

    $finish;
end

endmodule