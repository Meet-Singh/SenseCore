module register_enable_tb;

    reg clk;
    reg enable;
    reg D;

    wire Q;

    integer total_tests = 0;
    integer failed_tests = 0;

    // Instantiate register
    register_enable DUT(
        .clk(clk),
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
                $display("PASS: Enable=%b D=%b Q=%b",
                         enable, D, Q);
            end
            else begin
                failed_tests = failed_tests + 1;

                $display("FAIL: Enable=%b D=%b Expected Q=%b Got Q=%b",
                         enable, D, expected_Q, Q);
            end
        end
    endtask

    initial begin

        clk = 0;
        enable = 0;
        D = 0;

        $dumpfile("register_enable.vcd");
        $dumpvars(0, register_enable_tb);

        $display("Starting Register with Enable Verification");
        $display("-------------------------------------------");

        // Test 1: Enable = 1, store 1
        enable = 1;
        D = 1;
        @(posedge clk);
        check_result(1);

        // Test 2: Enable = 0, attempt to store 0
        enable = 0;
        D = 0;
        @(posedge clk);
        check_result(1);

        // Test 3: Enable = 1, store 0
        enable = 1;
        D = 0;
        @(posedge clk);
        check_result(0);

        // Test 4: Enable = 0, attempt to store 1
        enable = 0;
        D = 1;
        @(posedge clk);
        check_result(0);

        // Test 5: Enable = 1, store 1 again
        enable = 1;
        D = 1;
        @(posedge clk);
        check_result(1);

        $display("-------------------------------------------");
        $display("Total Tests: %0d", total_tests);
        $display("Failed Tests: %0d", failed_tests);

        if (failed_tests == 0)
            $display("FINAL RESULT: ALL TESTS PASSED");
        else
            $display("FINAL RESULT: SOME TESTS FAILED");

        $finish;
    end

endmodule
