module mac_unit_tb;

reg clk;
reg reset;
reg enable;
reg clear;

reg signed [7:0] A;
reg signed [7:0] B;

wire signed [15:0] product;
wire signed [31:0] accumulator;

integer total_tests = 0;
integer passed_tests = 0;
integer failed_tests = 0;

mac_unit uut(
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
initial clk = 0;
always #5 clk = ~clk;

// MAC operation verification task
task apply_operation;

    input signed [7:0] input_A;
    input signed [7:0] input_B;
    input enable_value;
    input clear_value;
    input integer expected_accumulator;

    begin

        @(negedge clk);

        A = input_A;
        B = input_B;
        enable = enable_value;
        clear = clear_value;

        @(posedge clk);
        #1;

        total_tests = total_tests + 1;

        if (accumulator === expected_accumulator)
        begin
            passed_tests = passed_tests + 1;

            $display(
                "PASS: A=%0d B=%0d Product=%0d Accumulator=%0d",
                A, B, product, accumulator
            );
        end

        else
        begin
            failed_tests = failed_tests + 1;

            $display(
                "FAIL: A=%0d B=%0d Expected=%0d Actual=%0d",
                A, B, expected_accumulator, accumulator
            );
        end

    end

endtask

initial
begin

    $dumpfile("mac_unit.vcd");
    $dumpvars(0, mac_unit_tb);

    $display("Starting MAC Unit Verification");
    $display("--------------------------------");

    reset = 1;
    enable = 0;
    clear = 0;
    A = 0;
    B = 0;

    repeat(2) @(posedge clk);
    #1;

    reset = 0;

    // Test 1: 2 * 3 = 6
    apply_operation(2, 3, 1, 0, 6);

    // Test 2: Accumulate 4 * 5
    // 6 + 20 = 26
    apply_operation(4, 5, 1, 0, 26);

    // Test 3: Negative multiplication
    // 26 + (-3 * 4) = 14
    apply_operation(-3, 4, 1, 0, 14);

    // Test 4: Negative * Negative
    // 14 + (-2 * -5) = 24
    apply_operation(-2, -5, 1, 0, 24);

    // Test 5: Enable disabled
    // Accumulator must remain 24
    apply_operation(7, 8, 0, 0, 24);

    // Test 6: Multiplication by zero
    // Accumulator remains 24
    apply_operation(0, 10, 1, 0, 24);

    // Test 7: Clear accumulator
    apply_operation(5, 5, 0, 1, 0);

    // Test 8: Large positive multiplication
    // 127 * 127 = 16129
    apply_operation(127, 127, 1, 0, 16129);

    // Test 9: Negative multiplication
    // 16129 + (-128 * 127) = -127
    apply_operation(-128, 127, 1, 0, -127);

    $display("--------------------------------");
    $display("Total Tests: %0d", total_tests);
    $display("Passed Tests: %0d", passed_tests);
    $display("Failed Tests: %0d", failed_tests);

    if (failed_tests == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");

    else
        $display("FINAL RESULT: TESTS FAILED");

    $finish;

end

endmodule