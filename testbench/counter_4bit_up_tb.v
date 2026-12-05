module counter_4bit_up_tb;

reg clk;
reg reset;

wire [3:0] count;

counter_4bit_up DUT(
    .clk(clk),
    .reset(reset),
    .count(count)
);

// Clock generation
always #5 clk = ~clk;

initial
begin
    $dumpfile("counter_4bit_up.vcd");
    $dumpvars(0, counter_4bit_up_tb);

    clk = 0;
    reset = 1;

    $display("Starting 4-bit Up Counter Verification");
    $display("--------------------------------------");

    // Test 1: Reset
    #10;
    if (count == 4'b0000)
        $display("PASS: Reset | Count = %b", count);
    else
        $display("FAIL: Reset");

    // Release reset
    reset = 0;

    // Test 2: Count from 1 to 15
    repeat (15)
    begin
        @(posedge clk);
        #1;
        $display("Count = %b | Decimal = %0d", count, count);
    end

    // Test 3: Rollover
    @(posedge clk);
    #1;

    if (count == 4'b0000)
        $display("PASS: Rollover | Count = %b", count);
    else
        $display("FAIL: Rollover");

    $display("--------------------------------------");
    $display("Counter Verification Completed");

    $finish;
end

endmodule