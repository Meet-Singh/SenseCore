module relu_activation_32(
    input signed [31:0] data_in,
    output reg signed [31:0] data_out
);

always @(*) begin

    if (data_in < 0)
        data_out = 32'sd0;

    else
        data_out = data_in;

end

endmodule
