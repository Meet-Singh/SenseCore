module single_neuron_datapath(

    input clk,
    input reset,
    input enable,
    input clear,

    input [2:0] address,
    input signed [7:0] input_data,

    output wire signed [31:0] accumulator,
    output wire signed [31:0] neuron_output

);

// Internal weight signal
wire signed [7:0] weight;

// MAC product
wire signed [15:0] product;


// Weight ROM
weight_rom WR (
    .address(address),
    .weight(weight)
);


// MAC Unit
mac_unit MAC (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .clear(clear),

    .A(input_data),
    .B(weight),

    .product(product),
    .accumulator(accumulator)
);


// ReLU Activation
relu_activation_32 RELU (
    .data_in(accumulator),
    .data_out(neuron_output)
);

endmodule
