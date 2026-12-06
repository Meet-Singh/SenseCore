module mealy_fsm(
    input clk,
    input reset,
    input start,
    input data_ready,
    input processing_done,
    output reg done,
    output reg [1:0] state
);

// State declarations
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
    case (state)

        IDLE:
            if (start)
                next_state = LOAD;
            else
                next_state = IDLE;

        LOAD:
            if (data_ready)
                next_state = PROCESS;
            else
                next_state = LOAD;

        PROCESS:
            if (processing_done)
                next_state = IDLE;
            else
                next_state = PROCESS;

        DONE:
            next_state = IDLE;

        default:
            next_state = IDLE;

    endcase
end

// Mealy output logic
always @(*)
begin
    if (state == PROCESS && processing_done)
        done = 1'b1;
    else
        done = 1'b0;
end

endmodule