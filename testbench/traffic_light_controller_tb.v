module traffic_light_controller_tb;

reg clk;
reg reset;

wire ns_red, ns_yellow, ns_green;
wire ew_red, ew_yellow, ew_green;
wire [1:0] state;

integer total_tests = 0;
integer passed_tests = 0;
integer failed_tests = 0;

localparam NS_GREEN  = 2'b00;
localparam NS_YELLOW = 2'b01;
localparam EW_GREEN  = 2'b10;
localparam EW_YELLOW = 2'b11;

traffic_light_controller #(
    .GREEN_TIME(5),
    .YELLOW_TIME(2)
) uut (
    .clk(clk),
    .reset(reset),
    .ns_red(ns_red),
    .ns_yellow(ns_yellow),
    .ns_green(ns_green),
    .ew_red(ew_red),
    .ew_yellow(ew_yellow),
    .ew_green(ew_green),
    .state(state)
);

// Clock generation
initial clk = 0;
always #5 clk = ~clk;

// State verification task
task check_state;
    input [1:0] expected_state;
    input expected_ns_red;
    input expected_ns_yellow;
    input expected_ns_green;
    input expected_ew_red;
    input expected_ew_yellow;
    input expected_ew_green;

    begin
        total_tests = total_tests + 1;

        if (
            state === expected_state &&
            ns_red === expected_ns_red &&
            ns_yellow === expected_ns_yellow &&
            ns_green === expected_ns_green &&
            ew_red === expected_ew_red &&
            ew_yellow === expected_ew_yellow &&
            ew_green === expected_ew_green
        )
        begin
            passed_tests = passed_tests + 1;
            $display("PASS: State=%b | NS=%b%b%b | EW=%b%b%b",
                state, ns_red, ns_yellow, ns_green,
                ew_red, ew_yellow, ew_green);
        end
        else
        begin
            failed_tests = failed_tests + 1;
            $display("FAIL: Expected state=%b, Actual state=%b",
                expected_state, state);
        end
    end
endtask

// Wait for a specified number of rising clock edges
task wait_cycles;
    input integer cycles;
    integer i;

    begin
        for (i = 0; i < cycles; i = i + 1)
            @(posedge clk);

        #1;
    end
endtask

initial
begin
    $dumpfile("traffic_light_controller.vcd");
    $dumpvars(0, traffic_light_controller_tb);

    $display("Starting Traffic Light Controller Verification");
    $display("-----------------------------------------------");

    reset = 1;

    repeat(2) @(posedge clk);
    #1;

    reset = 0;

    // Test 1: Initial NS Green
    check_state(NS_GREEN, 0, 0, 1, 1, 0, 0);

    // Test 2: NS Green duration = 5 cycles
    wait_cycles(4);
    check_state(NS_GREEN, 0, 0, 1, 1, 0, 0);

    // Test 3: NS Yellow
    wait_cycles(1);
    check_state(NS_YELLOW, 0, 1, 0, 1, 0, 0);

    // Test 4: NS Yellow duration = 2 cycles
    wait_cycles(1);
    check_state(NS_YELLOW, 0, 1, 0, 1, 0, 0);

    // Test 5: EW Green
    wait_cycles(1);
    check_state(EW_GREEN, 1, 0, 0, 0, 0, 1);

    // Test 6: EW Green duration = 5 cycles
    wait_cycles(4);
    check_state(EW_GREEN, 1, 0, 0, 0, 0, 1);

    // Test 7: EW Yellow
    wait_cycles(1);
    check_state(EW_YELLOW, 1, 0, 0, 0, 1, 0);

    // Test 8: EW Yellow duration = 2 cycles
    wait_cycles(1);
    check_state(EW_YELLOW, 1, 0, 0, 0, 1, 0);

    // Test 9: Return to NS Green
    wait_cycles(1);
    check_state(NS_GREEN, 0, 0, 1, 1, 0, 0);

    $display("-----------------------------------------------");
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