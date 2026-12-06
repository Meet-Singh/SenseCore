module sequence_detector_1011_tb;

reg clk;
reg reset;
reg din;
wire detected;
wire [1:0] state;

integer total_tests = 0;
integer passed_tests = 0;
integer failed_tests = 0;

sequence_detector_1011 uut(
    .clk(clk),
    .reset(reset),
    .din(din),
    .detected(detected),
    .state(state)
);

// Clock generation
initial clk = 0;
always #5 clk = ~clk;

// Task to send one bit and verify output
task send_bit;
    input bit_value;
    input expected_detected;

    begin
        @(negedge clk);
        din = bit_value;

        #1;

        total_tests = total_tests + 1;

        if (detected === expected_detected)
        begin
            passed_tests = passed_tests + 1;
            $display("PASS: din=%b detected=%b",
                     din, detected);
        end
        else
        begin
            failed_tests = failed_tests + 1;
            $display("FAIL: din=%b expected=%b actual=%b",
                     din, expected_detected, detected);
        end

        @(posedge clk);
        #1;
    end
endtask

initial
begin
    $dumpfile("sequence_detector_1011.vcd");
    $dumpvars(0, sequence_detector_1011_tb);

    $display("Starting 1011 Sequence Detector Verification");
    $display("---------------------------------------------");

    reset = 1;
    din = 0;

    repeat(2) @(posedge clk);
    #1;

    reset = 0;

    // Test 1: Detect 1011
    send_bit(1, 0);
    send_bit(0, 0);
    send_bit(1, 0);
    send_bit(1, 1);

    // Test 2: No detection for 1010
    send_bit(1, 0);
    send_bit(0, 0);
    send_bit(1, 0);
    send_bit(0, 0);

    // Test 3: Detect 1011 again
    send_bit(1, 0);
    send_bit(0, 0);
    send_bit(1, 0);
    send_bit(1, 1);

    // Test 4: Overlapping detection
    // Stream: 1011011
    send_bit(1, 0);
    send_bit(0, 0);
    send_bit(1, 0);
    send_bit(1, 1);
    send_bit(0, 0);
    send_bit(1, 0);
    send_bit(1, 1);

    $display("---------------------------------------------");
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
