module relu_activation(
    input signed [7:0] data_in,
    output reg signed [7:0] data_out
);

always @(*) begin

    if (data_in < 0)
        data_out = 8'sd0;

    else
        data_out = data_in;

end

endmodule
