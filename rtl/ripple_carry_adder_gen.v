module ripple_carry_adder_gen(
    input [3:0] A,
    input [3:0] B,
    output [3:0] Sum,
    output Cout
);

wire [4:0] Carry;

// Initial carry
assign Carry[0] = 1'b0;

genvar i;

generate

    for (i = 0; i < 4; i = i + 1) begin : FA_STAGE

        full_adder FA(
            .A(A[i]),
            .B(B[i]),
            .Cin(Carry[i]),
            .Sum(Sum[i]),
            .Cout(Carry[i+1])
        );

    end

endgenerate

assign Cout = Carry[4];

endmodule