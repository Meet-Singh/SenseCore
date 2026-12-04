module signed_adder_8bit_tb;

    reg signed [7:0] A;
    reg signed [7:0] B;

    wire signed [7:0] Sum;
    wire Overflow;

    integer total_tests = 0;
    integer failed_tests = 0;

    // Instantiate the signed adder
    signed_adder_8bit DUT(
        .A(A),
        .B(B),
        .Sum(Sum),
        .Overflow(Overflow)
    );

    // Task to check each test case
    task check_result;
        input signed [7:0] a;
        input signed [7:0] b;
        input signed [7:0] expected_sum;
        input expected_overflow;

        begin
            A = a;
            B = b;

            #10;

            total_tests = total_tests + 1;

            if (Sum === expected_sum &&
                Overflow === expected_overflow) begin

                $display("PASS: %0d + %0d = %0d | Overflow=%b",
                         A, B, Sum, Overflow);
            end
            else begin

                failed_tests = failed_tests + 1;

                $display("FAIL: A=%0d B=%0d | Expected Sum=%0d Overflow=%b | Got Sum=%0d Overflow=%b",
                         A, B, expected_sum, expected_overflow,
                         Sum, Overflow);
            end
        end
    endtask

    initial begin

        $display("Starting Signed 8-bit Adder Verification");
        $display("----------------------------------------");

        // Basic addition
        check_result(10, 20, 30, 0);
        check_result(-10, -20, -30, 0);
        check_result(10, -5, 5, 0);
        check_result(-10, 5, -5, 0);

        // Addition with zero
        check_result(0, 0, 0, 0);
        check_result(25, 0, 25, 0);
        check_result(-25, 0, -25, 0);

        // Boundary values
        check_result(127, 0, 127, 0);
        check_result(-128, 0, -128, 0);
        check_result(-1, 0, -1, 0);

        // Overflow cases
        check_result(127, 1, -128, 1);
        check_result(-128, -1, 127, 1);
        check_result(100, 50, -106, 1);
        check_result(-100, -50, 106, 1);

        // No overflow at opposite signs
        check_result(127, -128, -1, 0);
        check_result(-128, 127, -1, 0);

        $display("----------------------------------------");
        $display("Total Tests: %0d", total_tests);
        $display("Failed Tests: %0d", failed_tests);

        if (failed_tests == 0)
            $display("FINAL RESULT: ALL TESTS PASSED");
        else
            $display("FINAL RESULT: SOME TESTS FAILED");

        $finish;
    end

endmodule