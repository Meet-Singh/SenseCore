module sequence_detector_1011(
    input clk,
    input reset,
    input din,
    output reg detected,
    output reg [1:0] state
);

parameter S0 = 2'b00; // No match
parameter S1 = 2'b01; // Detected 1
parameter S2 = 2'b10; // Detected 10
parameter S3 = 2'b11; // Detected 101

reg [1:0] next_state;

// State register
always @(posedge clk)
begin
    if (reset)
        state <= S0;
    else
        state <= next_state;
end

// Next-state logic
always @(*)
begin
    case (state)

        S0:
            if (din)
                next_state = S1;
            else
                next_state = S0;

        S1:
            if (din)
                next_state = S1;
            else
                next_state = S2;

        S2:
            if (din)
                next_state = S3;
            else
                next_state = S0;

        S3:
            if (din)
                next_state = S1;
            else
                next_state = S2;

        default:
            next_state = S0;

    endcase
end

// Mealy output logic
always @(*)
begin
    if (state == S3 && din == 1'b1)
        detected = 1'b1;
    else
        detected = 1'b0;
end

endmodule
