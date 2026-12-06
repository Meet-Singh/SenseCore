module elevator_controller(
    input clk,
    input reset,

    input request_valid,
    input [1:0] request_floor,

    output reg [1:0] current_floor,
    output reg moving_up,
    output reg moving_down,
    output reg door_open,
    output reg [1:0] state
);

// State encoding
parameter IDLE      = 2'b00;
parameter MOVE_UP   = 2'b01;
parameter MOVE_DOWN = 2'b10;
parameter DOOR_OPEN = 2'b11;

reg [1:0] target_floor;

// State register and elevator movement
always @(posedge clk)
begin
    if (reset)
    begin
        state <= IDLE;
        current_floor <= 0;
        target_floor <= 0;
    end
    else
    begin
        case (state)

            IDLE:
            begin
                if (request_valid && request_floor <= 2)
                begin
                    target_floor <= request_floor;

                    if (request_floor > current_floor)
                        state <= MOVE_UP;

                    else if (request_floor < current_floor)
                        state <= MOVE_DOWN;

                    else
                        state <= DOOR_OPEN;
                end
            end

            MOVE_UP:
            begin
                current_floor <= current_floor + 1'b1;

                if (current_floor + 1'b1 == target_floor)
                    state <= DOOR_OPEN;
            end

            MOVE_DOWN:
            begin
                current_floor <= current_floor - 1'b1;

                if (current_floor - 1'b1 == target_floor)
                    state <= DOOR_OPEN;
            end

            DOOR_OPEN:
            begin
                state <= IDLE;
            end

            default:
            begin
                state <= IDLE;
            end

        endcase
    end
end

// Moore output logic
always @(*)
begin
    moving_up = 0;
    moving_down = 0;
    door_open = 0;

    case (state)

        IDLE:
        begin
        end

        MOVE_UP:
            moving_up = 1;

        MOVE_DOWN:
            moving_down = 1;

        DOOR_OPEN:
            door_open = 1;

        default:
        begin
        end

    endcase
end

endmodule
