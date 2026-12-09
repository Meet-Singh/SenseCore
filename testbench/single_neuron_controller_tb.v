`timescale 1ns/1ps

module single_neuron_controller_tb;

reg clk;
reg reset;
reg start;

wire mac_enable;
wire mac_clear;
wire [2:0] address;
wire done;

integer passed;
integer failed;
integer mac_count;
integer i;

single_neuron_controller DUT (
    .clk(clk),
    .reset(reset),
    .start(start),
    .mac_enable(mac_enable),
    .mac_clear(mac_clear),
    .address(address),
    .done(done)
);

// Clock generation
always #5 clk = ~clk;

// Check task
task check;
    input condition;
    input [8*100-1:0] message;

    begin
        if (condition) begin
            $display("PASS: %0s", message);
            passed = passed + 1;
        end
        else begin
            $display("FAIL: %0s", message);
            failed = failed + 1;
        end
    end
endtask

// Count MAC operations
always @(posedge clk) begin
    if (mac_enable)
        mac_count = mac_count + 1;
end

initial begin

    $dumpfile("single_neuron_controller.vcd");
    $dumpvars(0, single_neuron_controller_tb);

    clk = 0;
    reset = 0;
    start = 0;

    passed = 0;
    failed = 0;
    mac_count = 0;

    $display("--------------------------------------");
    $display("Single Neuron FSM Controller Test");
    $display("--------------------------------------");

    // TEST 1: Reset
    @(negedge clk);
    reset = 1;

    @(negedge clk);
    reset = 0;

    #1;
    check(!done && !mac_enable && !mac_clear,
          "Reset returns controller to IDLE");

    // TEST 2: Start
    @(negedge clk);
    start = 1;

    @(posedge clk);
    #1;
    check(mac_clear,
          "CLEAR state activates MAC clear");

    // Wait for first MAC operation
    @(posedge clk);
    #1;

    // TEST 3: Verify all eight MAC operations
    for (i = 0; i < 8; i = i + 1) begin

        wait(mac_enable == 1'b1);
        #1;

        check(address == i,
              "Correct address selected for MAC operation");

        @(negedge clk);
        check(mac_enable == 1'b1,
              "MAC enable remains active during operation");

        @(posedge clk);
        #1;

    end

    // TEST 4: Completion
    wait(done == 1'b1);
    #1;

    check(done,
          "Controller enters DONE state");

    check(mac_count == 8,
          "Exactly eight MAC operations executed");

    // TEST 5: Return to IDLE
    @(negedge clk);
    start = 0;

    @(posedge clk);
    #1;

    check(!done && !mac_enable,
          "Controller returns to IDLE");

    // FINAL RESULTS
    $display("--------------------------------------");
    $display("Total Tests: %0d", passed + failed);
    $display("Passed Tests: %0d", passed);
    $display("Failed Tests: %0d", failed);

    if (failed == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: SOME TESTS FAILED");

    $display("--------------------------------------");

    $finish;

end

endmodule
