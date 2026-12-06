`timescale 1ns/1ps

module relu_activation_tb;

reg signed [7:0] data_in;
wire signed [7:0] data_out;

integer total_tests;
integer passed_tests;
integer failed_tests;

integer i;

reg signed [7:0] expected_output;

// Instantiate ReLU module
relu_activation uut(
    .data_in(data_in),
    .data_out(data_out)
);

// Checking task
task check_relu;
    input signed [7:0] expected;
    input [100*8:1] test_name;

    begin
        total_tests = total_tests + 1;

        if (data_out === expected) begin
            passed_tests = passed_tests + 1;

            $display("PASS: %0s | Input=%0d Output=%0d",
                     test_name, data_in, data_out);
        end

        else begin
            failed_tests = failed_tests + 1;

            $display("FAIL: %0s | Input=%0d Expected=%0d Actual=%0d",
                     test_name, data_in, expected, data_out);
        end
    end
endtask

initial begin

    total_tests = 0;
    passed_tests = 0;
    failed_tests = 0;

    data_in = 0;

    $dumpfile("relu_activation.vcd");
    $dumpvars(0, relu_activation_tb);

    $display("--------------------------------------");
    $display("RELU ACTIVATION VERIFICATION STARTED");
    $display("--------------------------------------");

    // Test positive input
    data_in = 8'sd10;
    #10;
    check_relu(8'sd10, "Positive Input");

    // Test negative input
    data_in = -8'sd10;
    #10;
    check_relu(8'sd0, "Negative Input");

    // Test zero
    data_in = 8'sd0;
    #10;
    check_relu(8'sd0, "Zero Input");

    // Test maximum positive value
    data_in = 8'sd127;
    #10;
    check_relu(8'sd127, "Maximum Positive");

    // Test minimum negative value
    data_in = -8'sd128;
    #10;
    check_relu(8'sd0, "Minimum Negative");

    // Test positive boundary
    data_in = 8'sd1;
    #10;
    check_relu(8'sd1, "Positive Boundary");

    // Test negative boundary
    data_in = -8'sd1;
    #10;
    check_relu(8'sd0, "Negative Boundary");

    // Test all 256 signed input combinations
    for (i = -128; i <= 127; i = i + 1) begin

        data_in = i;
        #10;

        if (i < 0)
            expected_output = 8'sd0;
        else
            expected_output = i;

        check_relu(expected_output, "Exhaustive Input Test");

    end

    // Final results
    $display("--------------------------------------");
    $display("RELU VERIFICATION RESULTS");
    $display("--------------------------------------");

    $display("Total Tests : %0d", total_tests);
    $display("Passed      : %0d", passed_tests);
    $display("Failed      : %0d", failed_tests);

    if (failed_tests == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: VERIFICATION FAILED");

    $display("--------------------------------------");

    $finish;

end

endmodule
