module moore_fsm_tb;

reg clk;
reg reset;
reg start;
reg data_ready;
reg processing_done;

wire done;
wire [1:0] state;

integer pass_count;
integer fail_count;

moore_fsm DUT(
    .clk(clk),
    .reset(reset),
    .start(start),
    .data_ready(data_ready),
    .processing_done(processing_done),
    .done(done),
    .state(state)
);

// Clock generation
always #5 clk = ~clk;

// Test checking task
task check_state;
    input [1:0] expected_state;
    input expected_done;

    begin
        if (state == expected_state && done == expected_done)
        begin
            $display("PASS: State=%b Done=%b", state, done);
            pass_count = pass_count + 1;
        end
        else
        begin
            $display("FAIL: Expected State=%b Done=%b | Actual State=%b Done=%b",
                     expected_state, expected_done, state, done);
            fail_count = fail_count + 1;
        end
    end
endtask

initial
begin

    $dumpfile("moore_fsm.vcd");
    $dumpvars(0, moore_fsm_tb);

    clk = 0;
    reset = 1;

    start = 0;
    data_ready = 0;
    processing_done = 0;

    pass_count = 0;
    fail_count = 0;

    $display("Starting Moore FSM Verification");
    $display("--------------------------------");

    // Test 1: Reset
    @(posedge clk);
    #1;
    check_state(2'b00, 0);

    reset = 0;

    // Test 2: Remain in IDLE
    @(posedge clk);
    #1;
    check_state(2'b00, 0);

    // Test 3: IDLE -> LOAD
    start = 1;
    @(posedge clk);
    #1;
    check_state(2'b01, 0);

    start = 0;

    // Test 4: Remain in LOAD
    @(posedge clk);
    #1;
    check_state(2'b01, 0);

    // Test 5: LOAD -> PROCESS
    data_ready = 1;
    @(posedge clk);
    #1;
    check_state(2'b10, 0);

    data_ready = 0;

    // Test 6: Remain in PROCESS
    @(posedge clk);
    #1;
    check_state(2'b10, 0);

    // Test 7: PROCESS -> DONE
    processing_done = 1;
    @(posedge clk);
    #1;
    check_state(2'b11, 1);

    processing_done = 0;

    // Test 8: DONE -> IDLE
    @(posedge clk);
    #1;
    check_state(2'b00, 0);

    $display("--------------------------------");
    $display("Total Tests: %0d", pass_count + fail_count);
    $display("Passed Tests: %0d", pass_count);
    $display("Failed Tests: %0d", fail_count);

    if (fail_count == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: SOME TESTS FAILED");

    $finish;

end

endmodule