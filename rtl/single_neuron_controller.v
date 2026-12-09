module single_neuron_controller(

    input clk,
    input reset,
    input start,

    output reg mac_enable,
    output reg mac_clear,

    output reg [2:0] address,

    output reg done

);

// FSM states
localparam IDLE  = 3'b000;
localparam CLEAR = 3'b001;
localparam MAC   = 3'b010;
localparam NEXT  = 3'b011;
localparam DONE  = 3'b100;

// Internal registers
reg [2:0] state;
reg [2:0] next_state;

reg [2:0] count;


// State register
always @(posedge clk) begin

    if (reset) begin
        state <= IDLE;
        count <= 3'd0;
        address <= 3'd0;
    end

    else begin
        state <= next_state;

        case (state)

            CLEAR: begin
                count <= 3'd0;
                address <= 3'd0;
            end

            NEXT: begin
                if (count < 3'd7) begin
                    count <= count + 1'b1;
                    address <= address + 1'b1;
                end
            end

            default: begin
            end

        endcase

    end

end


// Next-state logic
always @(*) begin

    next_state = state;

    case (state)

        IDLE: begin
            if (start)
                next_state = CLEAR;
        end

        CLEAR: begin
            next_state = MAC;
        end

        MAC: begin
            next_state = NEXT;
        end

        NEXT: begin
            if (count == 3'd7)
                next_state = DONE;
            else
                next_state = MAC;
        end

        DONE: begin
            if (!start)
                next_state = IDLE;
        end

        default: begin
            next_state = IDLE;
        end

    endcase

end


// Moore output logic
always @(*) begin

    mac_enable = 1'b0;
    mac_clear = 1'b0;
    done = 1'b0;

    case (state)

        CLEAR: begin
            mac_clear = 1'b1;
        end

        MAC: begin
            mac_enable = 1'b1;
        end

        DONE: begin
            done = 1'b1;
        end

        default: begin
        end

    endcase

end

endmodule
