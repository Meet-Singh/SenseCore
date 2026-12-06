module vending_machine_tb;

reg clk;
reg reset;

reg coin_valid;
reg coin_5;
reg coin_10;

wire dispense;
wire change;
wire [1:0] state;

integer total_tests = 0;
integer passed_tests = 0;
integer failed_tests = 0;

localparam S0  = 2'b00;
localparam S5  = 2'b01;
localparam S10 = 2'b10;

vending_machine uut(
    .clk(clk),
    .reset(reset),
    .coin_valid(coin_valid),
    .coin_5(coin_5),
    .coin_10(coin_10),
    .dispense(dispense),
    .change(change),
    .state(state)
);

// Clock generation
initial clk = 0;
always #5 clk = ~clk;

// Apply one coin and verify the result
task insert_coin;
    input coin5_value;
    input coin10_value;
    input [1:0] expected_state;
    input expected_dispense;
    input expected_change;

    begin
        @(negedge clk);

        coin_valid = 1;
        coin_5 = coin5_value;
        coin_10 = coin10_value;

        #1;

        total_tests = total_tests + 1;

        if (dispense === expected_dispense &&
            change === expected_change)
        begin
            passed_tests = passed_tests + 1;
            $display("PASS: Coin5=%b Coin10=%b Dispense=%b Change=%b",
                     coin_5, coin_10, dispense, change);
        end
        else
        begin
            failed_tests = failed_tests + 1;
            $display("FAIL: Expected dispense=%b change=%b | Actual dispense=%b change=%b",
                     expected_dispense, expected_change,
                     dispense, change);
        end

        @(posedge clk);
        #1;

        if (state !== expected_state)
        begin
            failed_tests = failed_tests + 1;
            $display("FAIL: Expected state=%b Actual state=%b",
                     expected_state, state);
        end
        else
        begin
            passed_tests = passed_tests + 1;
            $display("PASS: State=%b", state);
        end

        @(negedge clk);
        coin_valid = 0;
        coin_5 = 0;
        coin_10 = 0;

        #1;
    end
endtask

initial
begin
    $dumpfile("vending_machine.vcd");
    $dumpvars(0, vending_machine_tb);

    $display("Starting Vending Machine Verification");
    $display("--------------------------------------");

    reset = 1;
    coin_valid = 0;
    coin_5 = 0;
    coin_10 = 0;

    repeat(2) @(posedge clk);
    #1;

    reset = 0;

    // Test 1: Insert ₹5
    insert_coin(1, 0, S5, 0, 0);

    // Test 2: Insert another ₹5
    insert_coin(1, 0, S10, 0, 0);

    // Test 3: Insert ₹5 to complete ₹15
    insert_coin(1, 0, S0, 1, 0);

    // Test 4: Insert ₹10
    insert_coin(0, 1, S10, 0, 0);

    // Test 5: Insert ₹5 to complete ₹15
    insert_coin(1, 0, S0, 1, 0);

    // Test 6: Insert ₹5
    insert_coin(1, 0, S5, 0, 0);

    // Test 7: Insert ₹10 to complete ₹15
    insert_coin(0, 1, S0, 1, 0);

    // Test 8: Insert ₹10
    insert_coin(0, 1, S10, 0, 0);

    // Test 9: Insert ₹10 (₹20 total)
    // Dispense product and return ₹5 change
    insert_coin(0, 1, S0, 1, 1);

    $display("--------------------------------------");
    $display("Total Checks: %0d", total_tests);
    $display("Passed Checks: %0d", passed_tests);
    $display("Failed Checks: %0d", failed_tests);

    if (failed_tests == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: TESTS FAILED");

    $finish;
end

endmodule
