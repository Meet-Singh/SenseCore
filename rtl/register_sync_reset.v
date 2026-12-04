module register_sync_reset(
    input clk,
    input reset,
    input enable,
    input D,
    output reg Q
);

    always @(posedge clk)
    begin
        if (reset)
            Q <= 1'b0;

        else if (enable)
            Q <= D;
    end

endmodule