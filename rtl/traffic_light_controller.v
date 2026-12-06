module traffic_light_controller(
    input clk,
    input reset,

    output reg ns_red,
    output reg ns_yellow,
    output reg ns_green,

    output reg ew_red,
    output reg ew_yellow,
    output reg ew_green,

    output reg [1:0] state
);

// State encoding
parameter NS_GREEN  = 2'b00;
parameter NS_YELLOW = 2'b01;
parameter EW_GREEN  = 2'b10;
parameter EW_YELLOW = 2'b11;

// Duration of each state
parameter GREEN_TIME  = 5;
parameter YELLOW_TIME = 2;

reg [3:0] timer;
reg [1:0] next_state;

// State register and timer
always @(posedge clk)
begin
    if (reset)
    begin
        state <= NS_GREEN;
        timer <= 0;
    end
    else
    begin
        if (timer == ((state == NS_GREEN || state == EW_GREEN)
                      ? GREEN_TIME - 1 : YELLOW_TIME - 1))
        begin
            state <= next_state;
            timer <= 0;
        end
        else
        begin
            timer <= timer + 1'b1;
        end
    end
end

// Next-state logic
always @(*)
begin
    case (state)

        NS_GREEN:
            next_state = NS_YELLOW;

        NS_YELLOW:
            next_state = EW_GREEN;

        EW_GREEN:
            next_state = EW_YELLOW;

        EW_YELLOW:
            next_state = NS_GREEN;

        default:
            next_state = NS_GREEN;

    endcase
end

// Moore output logic
always @(*)
begin
    ns_red = 0;
    ns_yellow = 0;
    ns_green = 0;

    ew_red = 0;
    ew_yellow = 0;
    ew_green = 0;

    case (state)

        NS_GREEN:
        begin
            ns_green = 1;
            ew_red = 1;
        end

        NS_YELLOW:
        begin
            ns_yellow = 1;
            ew_red = 1;
        end

        EW_GREEN:
        begin
            ns_red = 1;
            ew_green = 1;
        end

        EW_YELLOW:
        begin
            ns_red = 1;
            ew_yellow = 1;
        end

        default:
        begin
            ns_red = 1;
            ew_red = 1;
        end

    endcase
end

endmodule