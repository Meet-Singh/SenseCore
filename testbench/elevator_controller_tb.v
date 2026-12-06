module elevator_controller_tb;

reg clk;
reg reset;

reg request_valid;
reg [1:0] request_floor;

wire [1:0] current_floor;
wire moving_up;
wire moving_down;
wire door_open;
wire [1:0] state;

integer total_tests = 0;
integer passed_tests = 0;
integer failed_tests = 0;
integer wait_count;

localparam IDLE      = 2'b00;
localparam MOVE_UP   = 2'b01;
localparam MOVE_DOWN = 2'b10;
localparam DOOR_OPEN = 2'b11;

elevator_controller uut(
    .clk(clk),
    .reset(reset),
    .request_valid(request_valid),
    .request_floor(request_floor),
    .current_floor(current_floor),
    .moving_up(moving_up),
    .moving_down(moving_down),
    .door_open(door_open),
    .state(state)
);

// Clock generation
initial clk = 0;
always #5 clk = ~clk;

// Verify current floor and state
task check_result;
    input [1:0] expected_floor;
    input [1:0] expected_state;
    input expected_up;
    input expected_down;
    input expected_door;

    begin
        total_tests = total_tests + 1;

        if (
            current_floor === expected_floor &&
            state === expected_state &&
            moving_up === expected_up &&
            moving_down === expected_down &&
            door_open === expected_door
        )
        begin
            passed_tests = passed_tests + 1;
            $display("PASS: Floor=%d State=%b Up=%b Down=%b Door=%b",
                current_floor, state,
                moving_up, moving_down, door_open);
        end
        else
        begin
            failed_tests = failed_tests + 1;
            $display("FAIL: Expected Floor=%d State=%b",
                expected_floor, expected_state);

            $display("      Actual Floor=%d State=%b",
                current_floor, state);
        end
    end
endtask

// Send a floor request and wait for the door to open
task make_request;
    input [1:0] destination;

    begin
        @(negedge clk);

        request_valid = 1;
        request_floor = destination;

        @(posedge clk);
        #1;

        request_valid = 0;

        // Wait for elevator to reach destination
        wait_count = 0;

        while (state != DOOR_OPEN && wait_count < 4)
        begin
            @(posedge clk);
            #1;
            wait_count = wait_count + 1;
        end

        if (state == DOOR_OPEN)
        begin
            check_result(destination, DOOR_OPEN, 0, 0, 1);
        end
        else
        begin
            total_tests = total_tests + 1;
            failed_tests = failed_tests + 1;
            $display("FAIL: Elevator did not reach destination");
        end

        // Door closes and elevator returns to IDLE
        @(posedge clk);
        #1;

        check_result(destination, IDLE, 0, 0, 0);
    end
endtask

initial
begin
    $dumpfile("elevator_controller.vcd");
    $dumpvars(0, elevator_controller_tb);

    $display("Starting Elevator Controller Verification");
    $display("------------------------------------------");

    reset = 1;
    request_valid = 0;
    request_floor = 0;

    repeat(2) @(posedge clk);
    #1;

    reset = 0;

    check_result(0, IDLE, 0, 0, 0);

    // Test 1: Ground floor to second floor
    make_request(2);

    // Test 2: Second floor to first floor
    make_request(1);

    // Test 3: Request current floor
    make_request(1);

    // Test 4: First floor to ground floor
    make_request(0);

    $display("------------------------------------------");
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
