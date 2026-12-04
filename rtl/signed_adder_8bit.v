module signed_adder_8bit(
    input signed [7:0] A,
    input signed [7:0] B,
    output signed [7:0] Sum,
    output Overflow
);

wire signed [8:0] result;

// Perform 9-bit signed addition
assign result = {A[7], A} + {B[7], B};

// Extract the lower 8 bits
assign Sum = result[7:0];

// Detect signed overflow
assign Overflow = (A[7] == B[7]) &&
                  (Sum[7] != A[7]);

endmodule