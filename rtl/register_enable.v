module register_enable(
    input clk,
    input enable,
    input D,
    output reg Q
);

    always @(posedge clk)
    begin
        if (enable)
            Q <= D;
    end

endmodule