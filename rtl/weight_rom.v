module weight_rom(
    input [2:0] address,
    output reg signed [7:0] weight
);

// 8 locations, each storing an 8-bit signed weight
reg signed [7:0] memory [0:7];

// Initialize neural network weights
initial begin
    memory[0] = 8'sd2;
    memory[1] = -8'sd3;
    memory[2] = 8'sd5;
    memory[3] = 8'sd7;
    memory[4] = -8'sd2;
    memory[5] = 8'sd4;
    memory[6] = -8'sd6;
    memory[7] = 8'sd1;
end

// Read weight using address
always @(*) begin
    weight = memory[address];
end

endmodule
