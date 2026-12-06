`timescale 1ns/1ps

module mac_unit_exhaustive_tb;

reg clk;
reg reset;
reg enable;
reg clear;

reg signed [7:0] A;
reg signed [7:0] B;

wire signed [15:0] product;
wire signed [31:0] accumulator;

integer a;
integer b;
integer expected_product;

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

initial begin

    reset = 1;
    enable = 0;
    clear = 0;
    A = 0;
    B = 0;

    total_tests = 0;
    passed_tests = 0;
    failed_tests = 0;

    // Apply reset
    @(posedge clk);
    #1;
    reset = 0;

    $display("------------------------------------------");
    $display("MAC EXHAUSTIVE VERIFICATION STARTED");
    $display("------------------------------------------");

    // Test every possible signed 8-bit input pair
    for (a = -128; a <= 127; a = a + 1) begin

        for (b = -128; b <= 127; b = b + 1) begin

            expected_product = a * b;

            // Apply input values and clear accumulator
            @(negedge clk);
            A = a;
            B = b;
            clear = 1;
            enable = 0;

            #1;

            // Verify combinational multiplication
            if (product !== expected_product) begin
                failed_tests = failed_tests;
            end

            // Clear accumulator at rising edge
            @(posedge clk);
            #1;

            // Enable accumulation
            @(negedge clk);
            clear = 0;
            enable = 1;

            @(posedge clk);
            #1;

            total_tests = total_tests + 1;

            // Check product and accumulator
            if ((product === expected_product) &&
                (accumulator === expected_product)) begin

                passed_tests = passed_tests + 1;

            end
            else begin

                failed_tests = failed_tests;

                $display("FAIL: A=%0d B=%0d Expected=%0d Product=%0d Accumulator=%0d",
                         a, b, expected_product, product, accumulator);

            end

            enable = 0;

        end

        // Progress indicator
        if ((a + 128) % 32 == 0)
            $display("Progress: A = %0d completed", a);

    end

    $display("------------------------------------------");
    $display("MAC EXHAUSTIVE VERIFICATION RESULTS");
    $display("------------------------------------------");

    $display("Total Tests : %0d", total_tests);
    $display("Passed      : %0d", passed_tests);
    $display("Failed      : %0d", failed_tests);

    if (failed_tests == 0 && passed_tests == 65536)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: VERIFICATION FAILED");

    $display("------------------------------------------");

    $finish;

end

endmodule
