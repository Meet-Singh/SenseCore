module counter_4bit_down_tb;

reg clk;
reg reset;

wire [3:0] count;

counter_4bit_down DUT(
    .clk(clk),
    .reset(reset),
    .count(count)
);

// Clock generation
always #5 clk = ~clk;

initial
begin
    $dumpfile("counter_4bit_down.vcd");
    $dumpvars(0, counter_4bit_down_tb);

    clk = 0;
    reset = 1;

    $display("Starting 4-bit Down Counter Verification");
    $display("----------------------------------------");

    // Test 1: Reset
    #10;

    if (count == 4'b1111)
        $display("PASS: Reset | Count = %b", count);
    else
        $display("FAIL: Reset");

    reset = 0;

    // Test 2: Count from 14 to 0
    repeat (15)
    begin
        @(posedge clk);
        #1;
        $display("Count = %b | Decimal = %0d", count, count);
    end

    // Test 3: Underflow
    @(posedge clk);
    #1;

    if (count == 4'b1111)
        $display("PASS: Underflow | Count = %b", count);
    else
        $display("FAIL: Underflow");

    $display("----------------------------------------");
    $display("Down Counter Verification Completed");

    $finish;
end

endmodule