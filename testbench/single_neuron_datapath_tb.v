`timescale 1ns/1ps

module single_neuron_datapath_tb;

reg clk;
reg reset;
reg enable;
reg clear;

reg [2:0] address;
reg signed [7:0] input_data;

wire signed [31:0] accumulator;
wire signed [31:0] neuron_output;

integer passed;
integer failed;

single_neuron_datapath DUT (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .clear(clear),
    .address(address),
    .input_data(input_data),
    .accumulator(accumulator),
    .neuron_output(neuron_output)
);

// Clock generation
always #5 clk = ~clk;

// Apply one input and accumulate
task apply_input;
    input [2:0] addr;
    input signed [7:0] data;
    begin
        @(negedge clk);
        address = addr;
        input_data = data;
        enable = 1;

        @(negedge clk);
        enable = 0;
    end
endtask

// Check expected result
task check_result;
    input signed [31:0] expected_acc;
    input signed [31:0] expected_relu;
    begin
        if (accumulator === expected_acc &&
            neuron_output === expected_relu) begin

            $display("PASS: Accumulator=%0d ReLU=%0d",
                     accumulator, neuron_output);
            passed = passed + 1;

        end
        else begin

            $display("FAIL: Expected Acc=%0d ReLU=%0d | Actual Acc=%0d ReLU=%0d",
                     expected_acc, expected_relu,
                     accumulator, neuron_output);

            failed = failed + 1;
        end
    end
endtask

initial begin

    $dumpfile("single_neuron_datapath.vcd");
    $dumpvars(0, single_neuron_datapath_tb);

    clk = 0;
    reset = 0;
    enable = 0;
    clear = 0;
    address = 0;
    input_data = 0;

    passed = 0;
    failed = 0;

    $display("--------------------------------------");
    $display("Single Neuron Datapath Verification");
    $display("--------------------------------------");

    // Test 1: Reset
    @(negedge clk);
    reset = 1;

    @(negedge clk);
    reset = 0;

    check_result(0, 0);

    // Test 2: Positive accumulation
    // Inputs: 1, 2, 3, 4, 5, 6, 7, 8
    // Products: 2, -6, 15, 28, -10, 24, -42, 8
    // Expected accumulator = 19

    apply_input(0, 1);
    apply_input(1, 2);
    apply_input(2, 3);
    apply_input(3, 4);
    apply_input(4, 5);
    apply_input(5, 6);
    apply_input(6, 7);
    apply_input(7, 8);

    check_result(19, 19);

    // Test 3: Negative accumulation
    // Clear accumulator before next calculation

    @(negedge clk);
    clear = 1;

    @(negedge clk);
    clear = 0;

    // All inputs = 10
    // Sum of weights = 8
    // Expected accumulator = 80
    // This is positive, so test it separately.

    apply_input(0, 10);
    apply_input(1, 10);
    apply_input(2, 10);
    apply_input(3, 10);
    apply_input(4, 10);
    apply_input(5, 10);
    apply_input(6, 10);
    apply_input(7, 10);

    check_result(80, 80);

    // Test 4: Negative result
    @(negedge clk);
    clear = 1;

    @(negedge clk);
    clear = 0;

    // Only address 1: 10 * -3 = -30
    apply_input(1, 10);

    check_result(-30, 0);

    // Test 5: Zero result
    @(negedge clk);
    clear = 1;

    @(negedge clk);
    clear = 0;

    // All inputs zero
    apply_input(0, 0);
    apply_input(1, 0);
    apply_input(2, 0);
    apply_input(3, 0);
    apply_input(4, 0);
    apply_input(5, 0);
    apply_input(6, 0);
    apply_input(7, 0);

    check_result(0, 0);

    $display("--------------------------------------");
    $display("Total Tests: %0d", passed + failed);
    $display("Passed Tests: %0d", passed);
    $display("Failed Tests: %0d", failed);

    if (failed == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: SOME TESTS FAILED");

    $display("--------------------------------------");

    $finish;

end

endmodule