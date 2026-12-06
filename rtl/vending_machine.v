module vending_machine(
    input clk,
    input reset,

    input coin_valid,
    input coin_5,
    input coin_10,

    output reg dispense,
    output reg change,
    output reg [1:0] state
);

// State encoding
parameter S0  = 2'b00;
parameter S5  = 2'b01;
parameter S10 = 2'b10;
parameter S15 = 2'b11;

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
    next_state = state;

    case (state)

        S0:
        begin
            if (coin_valid && coin_5)
                next_state = S5;
            else if (coin_valid && coin_10)
                next_state = S10;
        end

        S5:
        begin
            if (coin_valid && coin_5)
                next_state = S10;
            else if (coin_valid && coin_10)
                next_state = S15;
        end

        S10:
        begin
            if (coin_valid && coin_5)
                next_state = S0;
            else if (coin_valid && coin_10)
                next_state = S0;
        end

        S15:
            next_state = S0;

        default:
            next_state = S0;

    endcase
end

// Mealy output logic
always @(*)
begin
    dispense = 0;
    change = 0;

    if (coin_valid)
    begin
        if (state == S5 && coin_10)
            dispense = 1;

        else if (state == S10 && coin_5)
            dispense = 1;

        else if (state == S10 && coin_10)
        begin
            dispense = 1;
            change = 1;
        end
    end
end

endmodule