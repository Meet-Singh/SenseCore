module ripple_carry_adder(
    input [3:0] A,
    input [3:0] B,
    output [3:0] Sum,
    output Cout
);

wire C1, C2, C3;

// First Full Adder
full_adder FA0(
    .A(A[0]),
    .B(B[0]),
    .Cin(1'b0),
    .Sum(Sum[0]),
    .Cout(C1)
);

// Second Full Adder
full_adder FA1(
    .A(A[1]),
    .B(B[1]),
    .Cin(C1),
    .Sum(Sum[1]),
    .Cout(C2)
);

// Third Full Adder
full_adder FA2(
    .A(A[2]),
    .B(B[2]),
    .Cin(C2),
    .Sum(Sum[2]),
    .Cout(C3)
);

// Fourth Full Adder
full_adder FA3(
    .A(A[3]),
    .B(B[3]),
    .Cin(C3),
    .Sum(Sum[3]),
    .Cout(Cout)
);

endmodule