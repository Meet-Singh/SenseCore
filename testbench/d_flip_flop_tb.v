module d_flip_flop_tb;

    reg clk;
    reg D;
    wire Q;

    integer total_tests = 0;
    integer failed_tests = 0;

    // Instantiate D Flip-Flop
    d_flip_flop DUT(
        .clk(clk),
        .D(D),
        .Q(Q)
    );

    // Generate clock with 10 time-unit period
    always #5 clk = ~clk;

    task check_result;
        input expected_Q;

        begin
            #1;
            total_tests = total_tests + 1;

            if (Q === expected_Q) begin
                $display("PASS: D=%b | Q=%b",
                         D, Q);
            end
            else begin
                failed_tests = failed_tests + 1;

                $display("FAIL: D=%b | Expected Q=%b | Got Q=%b",
                         D, expected_Q, Q);
            end
        end
    endtask

    initial begin

        clk = 0;
        D = 0;

        $dumpfile("d_flip_flop.vcd");
        $dumpvars(0, d_flip_flop_tb);

        $display("Starting D Flip-Flop Verification");
        $display("--------------------------------");

        // Test 1: Store 0
        D = 0;
        @(posedge clk);
        check_result(0);

        // Test 2: Store 1
        D = 1;
        @(posedge clk);
        check_result(1);

        // Test 3: Store 0 again
        D = 0;
        @(posedge clk);
        check_result(0);

        // Test 4: Check output remains unchanged
        D = 1;
        #2;
        total_tests = total_tests + 1;

        if (Q === 0)
            $display("PASS: Q holds previous value without rising edge");
        else begin
            failed_tests = failed_tests + 1;
            $display("FAIL: Q changed without rising edge");
        end

        // Test 5: Store 1
        @(posedge clk);
        check_result(1);

        $display("--------------------------------");
        $display("Total Tests: %0d", total_tests);
        $display("Failed Tests: %0d", failed_tests);

        if (failed_tests == 0)
            $display("FINAL RESULT: ALL TESTS PASSED");
        else
            $display("FINAL RESULT: SOME TESTS FAILED");

        $finish;
    end

endmodule