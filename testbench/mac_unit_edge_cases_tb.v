`timescale 1ns/1ps

module mac_unit_edge_cases_tb;

reg clk;
reg reset;
reg enable;
reg clear;

reg signed [7:0] A;
reg signed [7:0] B;

wire signed [15:0] product;
wire signed [31:0] accumulator;

integer total_tests;
integer passed_tests;
integer failed_tests;

mac_unit uut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .clear(clear),
    .A(A),
    .B(B),
    .product(product),
    .accumulator(accumulator)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Reusable checking task
task check_accumulator;
    input signed [31:0] expected;
    input [200*8:1] test_name;

    begin
        total_tests = total_tests + 1;

        if (accumulator === expected) begin
            passed_tests = passed_tests + 1;
            $display("PASS: %0s | Accumulator = %0d",
                     test_name, accumulator);
        end
        else begin
            failed_tests = failed_tests + 1;
            $display("FAIL: %0s | Expected = %0d, Actual = %0d",
                     test_name, expected, accumulator);
        end
    end
endtask

initial begin

    reset = 0;
    enable = 0;
    clear = 0;
    A = 0;
    B = 0;

    total_tests = 0;
    passed_tests = 0;
    failed_tests = 0;

    $dumpfile("mac_unit_edge_cases.vcd");
    $dumpvars(0, mac_unit_edge_cases_tb);

    $display("----------------------------------------");
    $display("MAC EDGE-CASE VERIFICATION STARTED");
    $display("----------------------------------------");

    // TEST 1: Reset
    @(negedge clk);
    reset = 1;

    @(posedge clk);
    #1;
    check_accumulator(0, "Synchronous Reset");

    // TEST 2: Normal accumulation
    @(negedge clk);
    reset = 0;
    enable = 1;
    A = 8'sd2;
    B = 8'sd3;

    @(posedge clk);
    #1;
    check_accumulator(6, "First Accumulation");

    // TEST 3: Multiple accumulation
    @(negedge clk);
    A = 8'sd4;
    B = 8'sd5;

    @(posedge clk);
    #1;
    check_accumulator(26, "Second Accumulation");

    // TEST 4: Enable disabled
    @(negedge clk);
    enable = 0;
    A = 8'sd10;
    B = 8'sd10;

    @(posedge clk);
    #1;
    check_accumulator(26, "Enable Disabled Hold");

    // TEST 5: Clear accumulator
    @(negedge clk);
    clear = 1;
    enable = 0;

    @(posedge clk);
    #1;
    check_accumulator(0, "Accumulator Clear");

    // TEST 6: Negative accumulation
    @(negedge clk);
    clear = 0;
    enable = 1;
    A = -8'sd3;
    B = 8'sd4;

    @(posedge clk);
    #1;
    check_accumulator(-12, "Negative Accumulation");

    // TEST 7: Mixed accumulation
    @(negedge clk);
    A = 8'sd5;
    B = 8'sd2;

    @(posedge clk);
    #1;
    check_accumulator(-2, "Mixed Positive and Negative");

    // TEST 8: Reset during operation
    @(negedge clk);
    reset = 1;

    @(posedge clk);
    #1;
    check_accumulator(0, "Reset During Operation");

    // TEST 9: Clear priority over enable
    @(negedge clk);
    reset = 0;
    clear = 0;
    enable = 1;
    A = 8'sd3;
    B = 8'sd4;

    @(posedge clk);
    #1;
    check_accumulator(12, "Prepare Clear Priority");

    @(negedge clk);
    clear = 1;
    enable = 1;
    A = 8'sd5;
    B = 8'sd5;

    @(posedge clk);
    #1;
    check_accumulator(0, "Clear Priority Over Enable");

    // TEST 10: Maximum positive product
    @(negedge clk);
    clear = 0;
    enable = 1;
    A = 8'sd127;
    B = 8'sd127;

    @(posedge clk);
    #1;
    check_accumulator(16129, "Maximum Positive Product");

    // TEST 11: Minimum negative input
    @(negedge clk);
    clear = 1;

    @(posedge clk);
    #1;

    @(negedge clk);
    clear = 0;
    A = -8'sd128;
    B = 8'sd127;

    @(posedge clk);
    #1;
    check_accumulator(-16256, "Minimum Negative Input");

// TEST 12: Accumulator overflow
@(negedge clk);
clear = 1;
enable = 0;

@(posedge clk);
#1;

// Directly initialize accumulator for overflow testing.
// This is a testbench-only operation.
uut.accumulator = 32'sh7FFFFFFF;

@(negedge clk);
clear = 0;
enable = 1;
A = 8'sd1;
B = 8'sd1;

@(posedge clk);
#1;

check_accumulator(-2147483648, "32-bit Signed Overflow");

    // FINAL RESULTS
    $display("----------------------------------------");
    $display("MAC EDGE-CASE VERIFICATION RESULTS");
    $display("----------------------------------------");

    $display("Total Tests : %0d", total_tests);
    $display("Passed      : %0d", passed_tests);
    $display("Failed      : %0d", failed_tests);

    if (failed_tests == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: VERIFICATION FAILED");

    $display("----------------------------------------");

    $finish;

end

endmodule
