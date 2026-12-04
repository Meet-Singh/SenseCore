module signed_multiplier_8bit(
    input signed [7:0] A,
    input signed [7:0] B,
    output signed [15:0] Product
);

    // Perform signed multiplication
    assign Product = A * B;

endmodule
