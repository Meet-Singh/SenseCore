module fsm_binary(
    input clk,
    input reset,
    input start,
    output reg [1:0] state
);

// Binary state encoding
parameter IDLE    = 2'b00;
parameter LOAD    = 2'b01;
parameter PROCESS = 2'b10;
parameter DONE    = 2'b11;

reg [1:0] next_state;

// State register
always @(posedge clk)
begin
    if (reset)
        state <= IDLE;
    else
        state <= next_state;
end

// Next-state logic
always @(*)
begin
    case(state)

        IDLE:
            if(start)
                next_state = LOAD;
            else
                next_state = IDLE;

        LOAD:
            next_state = PROCESS;

        PROCESS:
            next_state = DONE;

        DONE:
            next_state = IDLE;

        default:
            next_state = IDLE;

    endcase
end

endmodule
