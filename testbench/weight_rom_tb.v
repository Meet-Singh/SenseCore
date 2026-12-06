`timescale 1ns/1ps

module weight_rom_tb;

reg [2:0] address;
wire signed [7:0] weight;

integer total_tests;
integer passed_tests;
integer failed_tests;

integer i;

reg signed [7:0] expected_weight;

// Instantiate ROM
weight_rom uut(
    .address(address),
    .weight(weight)
);

// Expected weight checker
task check_weight;
    input signed [7:0] expected;
    input [100*8:1] test_name;

    begin
        total_tests = total_tests + 1;

        if (weight === expected) begin
            passed_tests = passed_tests + 1;

            $display("PASS: %0s | Address=%0d Weight=%0d",
                     test_name, address, weight);
        end
        else begin
            failed_tests = failed_tests + 1;

            $display("FAIL: %0s | Address=%0d Expected=%0d Actual=%0d",
                     test_name, address, expected, weight);
        end
    end
endtask

initial begin

    total_tests = 0;
    passed_tests = 0;
    failed_tests = 0;
    address = 0;

    $dumpfile("weight_rom.vcd");
    $dumpvars(0, weight_rom_tb);

    $display("----------------------------------");
    $display("WEIGHT ROM VERIFICATION STARTED");
    $display("----------------------------------");

    // Test all 8 memory locations
    for (i = 0; i < 8; i = i + 1) begin

        address = i;

        #10;

        case (i)
            0: expected_weight = 8'sd2;
            1: expected_weight = -8'sd3;
            2: expected_weight = 8'sd5;
            3: expected_weight = 8'sd7;
            4: expected_weight = -8'sd2;
            5: expected_weight = 8'sd4;
            6: expected_weight = -8'sd6;
            7: expected_weight = 8'sd1;
        endcase

        check_weight(expected_weight, "ROM Read");
    end

    // Final results
    $display("----------------------------------");
    $display("WEIGHT ROM VERIFICATION RESULTS");
    $display("----------------------------------");

    $display("Total Tests : %0d", total_tests);
    $display("Passed      : %0d", passed_tests);
    $display("Failed      : %0d", failed_tests);

    if (failed_tests == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: VERIFICATION FAILED");

    $display("----------------------------------");

    $finish;

end

endmodule
