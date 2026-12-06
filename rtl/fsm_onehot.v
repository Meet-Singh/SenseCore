module fsm_onehot(
    input clk,
    input reset,
    input start,
    output reg [3:0] state
);

// One-Hot state encoding
parameter IDLE    = 4'b0001;
parameter LOAD    = 4'b0010;
parameter PROCESS = 4'b0100;
parameter DONE    = 4'b1000;

reg [3:0] next_state;

// State register
always @(posedge clk)
begin
    if(reset)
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