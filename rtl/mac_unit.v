module mac_unit(
    input clk,
    input reset,
    input enable,
    input clear,

    input signed [7:0] A,
    input signed [7:0] B,

    output wire signed [15:0] product,
    output reg signed [31:0] accumulator
);

// Signed multiplication
assign product = A * B;

// Multiply-Accumulate operation
always @(posedge clk)
begin
    if (reset)
        accumulator <= 32'sd0;

    else if (clear)
        accumulator <= 32'sd0;

    else if (enable)
        accumulator <= accumulator +
                       {{16{product[15]}}, product};

end

endmodule
