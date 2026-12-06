module fsm_encoding_tb;

reg clk;
reg reset;
reg start;

wire [1:0] binary_state;
wire [3:0] onehot_state;
wire [1:0] gray_state;

integer pass_count;
integer fail_count;

fsm_binary B1(
    .clk(clk),
    .reset(reset),
    .start(start),
    .state(binary_state)
);

fsm_onehot B2(
    .clk(clk),
    .reset(reset),
    .start(start),
    .state(onehot_state)
);

fsm_gray B3(
    .clk(clk),
    .reset(reset),
    .start(start),
    .state(gray_state)
);

always #5 clk = ~clk;

initial
begin

    $dumpfile("fsm_encoding.vcd");
    $dumpvars(0, fsm_encoding_tb);

    clk = 0;
    reset = 1;
    start = 0;

    pass_count = 0;
    fail_count = 0;

    $display("Starting FSM Encoding Verification");
    $display("-----------------------------------");

    // Test 1: Reset
    @(posedge clk);
    #1;

    if(binary_state == 2'b00 &&
       onehot_state == 4'b0001 &&
       gray_state == 2'b00)
    begin
        $display("PASS: Reset");
        pass_count = pass_count + 1;
    end
    else
    begin
        $display("FAIL: Reset");
        fail_count = fail_count + 1;
    end

    reset = 0;

    // Test 2: IDLE -> LOAD
    start = 1;

    @(posedge clk);
    #1;

    if(binary_state == 2'b01 &&
       onehot_state == 4'b0010 &&
       gray_state == 2'b01)
    begin
        $display("PASS: LOAD");
        pass_count = pass_count + 1;
    end
    else
    begin
        $display("FAIL: LOAD");
        fail_count = fail_count + 1;
    end

    start = 0;

    // Test 3: LOAD -> PROCESS
    @(posedge clk);
    #1;

    if(binary_state == 2'b10 &&
       onehot_state == 4'b0100 &&
       gray_state == 2'b11)
    begin
        $display("PASS: PROCESS");
        pass_count = pass_count + 1;
    end
    else
    begin
        $display("FAIL: PROCESS");
        fail_count = fail_count + 1;
    end

    // Test 4: PROCESS -> DONE
    @(posedge clk);
    #1;

    if(binary_state == 2'b11 &&
       onehot_state == 4'b1000 &&
       gray_state == 2'b10)
    begin
        $display("PASS: DONE");
        pass_count = pass_count + 1;
    end
    else
    begin
        $display("FAIL: DONE");
        fail_count = fail_count + 1;
    end

    // Test 5: DONE -> IDLE
    @(posedge clk);
    #1;

    if(binary_state == 2'b00 &&
       onehot_state == 4'b0001 &&
       gray_state == 2'b00)
    begin
        $display("PASS: Return to IDLE");
        pass_count = pass_count + 1;
    end
    else
    begin
        $display("FAIL: Return to IDLE");
        fail_count = fail_count + 1;
    end

    $display("-----------------------------------");
    $display("Total Tests: %0d", pass_count + fail_count);
    $display("Passed Tests: %0d", pass_count);
    $display("Failed Tests: %0d", fail_count);

    if(fail_count == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: SOME TESTS FAILED");

    $finish;

end

endmodule
