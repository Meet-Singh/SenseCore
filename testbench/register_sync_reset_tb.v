module register_sync_reset_tb;

    reg clk;
    reg reset;
    reg enable;
    reg D;

    wire Q;

    integer total_tests = 0;
    integer failed_tests = 0;

    // Instantiate register
    register_sync_reset DUT(
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .D(D),
        .Q(Q)
    );

    // Generate clock
    always #5 clk = ~clk;

    task check_result;
        input expected_Q;

        begin
            #1;
            total_tests = total_tests + 1;

            if (Q === expected_Q) begin
                $display("PASS: Reset=%b Enable=%b D=%b | Q=%b",
                         reset, enable, D, Q);
            end
            else begin
                failed_tests = failed_tests + 1;

                $display("FAIL: Reset=%b Enable=%b D=%b | Expected Q=%b Got Q=%b",
                         reset, enable, D, expected_Q, Q);
            end
        end
    endtask

    initial begin

        clk = 0;
        reset = 0;
        enable = 0;
        D = 0;

        $dumpfile("register_sync_reset.vcd");
        $dumpvars(0, register_sync_reset_tb);

        $display("Starting Synchronous Reset Register Verification");
        $display("------------------------------------------------");

        // Test 1: Store 1
        enable = 1;
        D = 1;
        @(posedge clk);
        check_result(1);

        // Test 2: Reset active, clear Q
        reset = 1;
        enable = 0;
        @(posedge clk);
        check_result(0);

        // Test 3: Reset inactive, store 1
        reset = 0;
        enable = 1;
        D = 1;
        @(posedge clk);
        check_result(1);

        // Test 4: Enable disabled, hold previous value
        enable = 0;
        D = 0;
        @(posedge clk);
        check_result(1);

        // Test 5: Reset has priority over Enable
        reset = 1;
        enable = 1;
        D = 1;
        @(posedge clk);
        check_result(0);

        // Test 6: Reset inactive, store 0
        reset = 0;
        enable = 1;
        D = 0;
        @(posedge clk);
        check_result(0);

        $display("------------------------------------------------");
        $display("Total Tests: %0d", total_tests);
        $display("Failed Tests: %0d", failed_tests);

        if (failed_tests == 0)
            $display("FINAL RESULT: ALL TESTS PASSED");
        else
            $display("FINAL RESULT: SOME TESTS FAILED");

        $finish;
    end

endmodule