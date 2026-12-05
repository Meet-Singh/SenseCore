module counter_4bit_up_down_tb;

reg clk;
reg reset;
reg up_down;

wire [3:0] count;

integer pass_count;
integer fail_count;

counter_4bit_up_down DUT(
    .clk(clk),
    .reset(reset),
    .up_down(up_down),
    .count(count)
);

// Clock generation
always #5 clk = ~clk;

// Test task
task check_count;
    input [3:0] expected;
    input [127:0] test_name;

    begin
        if (count === expected) begin
            $display("PASS: %0s | Count = %b", test_name, count);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: %0s | Expected = %b | Actual = %b",
                     test_name, expected, count);
            fail_count = fail_count + 1;
        end
    end
endtask

initial
begin
    $dumpfile("counter_4bit_up_down.vcd");
    $dumpvars(0, counter_4bit_up_down_tb);

    clk = 0;
    reset = 1;
    up_down = 1;

    pass_count = 0;
    fail_count = 0;

    $display("Starting 4-bit Up/Down Counter Verification");
    $display("-------------------------------------------");

    // Test 1: Reset
    @(posedge clk);
    #1;
    check_count(4'b0000, "Reset");

    reset = 0;

    // Test 2: Up Counting
    up_down = 1;

    repeat (5) begin
        @(posedge clk);
        #1;
        check_count(count - 1'b1, "Up Counting");
    end

    // Test 3: Down Counting
    up_down = 0;

    repeat (5) begin
        @(posedge clk);
        #1;
        check_count(count + 1'b1, "Down Counting");
    end

    // Test 4: Down Counter Underflow
    up_down = 0;

    // Reach zero first
    while (count != 4'b0000) begin
        @(posedge clk);
        #1;
    end

    @(posedge clk);
    #1;
    check_count(4'b1111, "Down Counter Underflow");

    // Test 5: Up Counter Overflow
    up_down = 1;

    // Reach maximum value
    while (count != 4'b1111) begin
        @(posedge clk);
        #1;
    end

    @(posedge clk);
    #1;
    check_count(4'b0000, "Up Counter Overflow");

    // Final result
    $display("-------------------------------------------");
    $display("Total Tests: %0d", pass_count + fail_count);
    $display("Passed Tests: %0d", pass_count);
    $display("Failed Tests: %0d", fail_count);

    if (fail_count == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: SOME TESTS FAILED");

    $finish;
end

endmodule