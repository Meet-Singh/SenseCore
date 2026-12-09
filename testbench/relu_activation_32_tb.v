`timescale 1ns/1ps

module relu_activation_32_tb;

reg signed [31:0] data_in;
wire signed [31:0] data_out;

integer passed;
integer failed;

integer i;

reg signed [31:0] test_values [0:9];

relu_activation_32 uut (
    .data_in(data_in),
    .data_out(data_out)
);

// Task to check expected output
task check_result;

    input signed [31:0] expected;

    begin

        #10;

        if (data_out === expected) begin

            $display("PASS: Input = %0d | Output = %0d",
                     data_in, data_out);

            passed = passed + 1;

        end

        else begin

            $display("FAIL: Input = %0d | Expected = %0d | Actual = %0d",
                     data_in, expected, data_out);

            failed = failed + 1;

        end

    end

endtask

initial begin

    $dumpfile("relu_activation_32.vcd");
    $dumpvars(0, relu_activation_32_tb);

    passed = 0;
    failed = 0;

    $display("-----------------------------------");
    $display("32-bit Signed ReLU Verification");
    $display("-----------------------------------");

    // Test 1: Positive number
    data_in = 32'sd25;
    check_result(32'sd25);

    // Test 2: Negative number
    data_in = -32'sd15;
    check_result(32'sd0);

    // Test 3: Zero
    data_in = 32'sd0;
    check_result(32'sd0);

    // Test 4: Large positive number
    data_in = 32'sd100000;
    check_result(32'sd100000);

    // Test 5: Large negative number
    data_in = -32'sd100000;
    check_result(32'sd0);

    // Test 6: Maximum signed 32-bit number
    data_in = 32'sh7FFFFFFF;
    check_result(32'sh7FFFFFFF);

    // Test 7: Minimum signed 32-bit number
    data_in = 32'sh80000000;
    check_result(32'sd0);

    // Test 8: Positive one
    data_in = 32'sd1;
    check_result(32'sd1);

    // Test 9: Negative one
    data_in = -32'sd1;
    check_result(32'sd0);

    // Test 10: Another positive value
    data_in = 32'sd214748;
    check_result(32'sd214748);

    $display("-----------------------------------");
    $display("Total Tests: %0d", passed + failed);
    $display("Passed Tests: %0d", passed);
    $display("Failed Tests: %0d", failed);
    $display("-----------------------------------");

    if (failed == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");

    else
        $display("FINAL RESULT: SOME TESTS FAILED");

    $finish;

end

endmodule
