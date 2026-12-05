module counter_mod10_tb;

reg clk;
reg reset;

wire [3:0] count;

integer pass_count;
integer fail_count;
integer i;

counter_mod10 DUT(
    .clk(clk),
    .reset(reset),
    .count(count)
);

// Clock generation
always #5 clk = ~clk;

initial
begin
    $dumpfile("counter_mod10.vcd");
    $dumpvars(0, counter_mod10_tb);

    clk = 0;
    reset = 1;

    pass_count = 0;
    fail_count = 0;

    $display("Starting MOD-10 Counter Verification");
    $display("------------------------------------");

    // Test 1: Reset
    @(posedge clk);
    #1;

    if (count == 4'b0000) begin
        $display("PASS: Reset | Count = %b", count);
        pass_count = pass_count + 1;
    end
    else begin
        $display("FAIL: Reset");
        fail_count = fail_count + 1;
    end

    reset = 0;

    // Test 2: Counting from 1 to 9
    for (i = 1; i <= 9; i = i + 1)
    begin
        @(posedge clk);
        #1;

        if (count == i) begin
            $display("PASS: Count = %b | Decimal = %0d", count, count);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: Expected = %0d | Actual = %0d", i, count);
            fail_count = fail_count + 1;
        end
    end

    // Test 3: Rollover from 9 to 0
    @(posedge clk);
    #1;

    if (count == 4'b0000) begin
        $display("PASS: Rollover | Count = %b", count);
        pass_count = pass_count + 1;
    end
    else begin
        $display("FAIL: Rollover");
        fail_count = fail_count + 1;
    end

    // Final Result
    $display("------------------------------------");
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