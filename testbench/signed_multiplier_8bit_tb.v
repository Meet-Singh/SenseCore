module signed_multiplier_8bit_tb;

    reg signed [7:0] A;
    reg signed [7:0] B;

    wire signed [15:0] Product;

    integer total_tests = 0;
    integer failed_tests = 0;

    // Instantiate the multiplier
    signed_multiplier_8bit DUT(
        .A(A),
        .B(B),
        .Product(Product)
    );

    // Task to check multiplication results
    task check_result;
        input signed [7:0] a;
        input signed [7:0] b;
        input signed [15:0] expected_product;

        begin
            A = a;
            B = b;

            #10;

            total_tests = total_tests + 1;

            if (Product === expected_product) begin
                $display("PASS: %0d x %0d = %0d",
                         A, B, Product);
            end
            else begin
                failed_tests = failed_tests + 1;

                $display("FAIL: A=%0d B=%0d | Expected=%0d | Got=%0d",
                         A, B, expected_product, Product);
            end
        end
    endtask

    initial begin

        $display("Starting Signed 8-bit Multiplier Verification");
        $display("---------------------------------------------");

        // Basic multiplication
        check_result(10, 5, 50);
        check_result(12, 4, 48);
        check_result(7, 8, 56);

        // Negative multiplication
        check_result(-10, 5, -50);
        check_result(10, -5, -50);
        check_result(-10, -5, 50);

        // Multiplication by zero
        check_result(0, 10, 0);
        check_result(-25, 0, 0);

        // Multiplication by one
        check_result(25, 1, 25);
        check_result(-25, 1, -25);

        // Boundary values
        check_result(127, 127, 16129);
        check_result(-128, 127, -16256);
        check_result(-128, -128, 16384);
        check_result(127, -128, -16256);

        // Additional negative cases
        check_result(-1, -1, 1);
        check_result(-1, 127, -127);

        $display("---------------------------------------------");
        $display("Total Tests: %0d", total_tests);
        $display("Failed Tests: %0d", failed_tests);

        if (failed_tests == 0)
            $display("FINAL RESULT: ALL TESTS PASSED");
        else
            $display("FINAL RESULT: SOME TESTS FAILED");

        $finish;
    end

endmodule