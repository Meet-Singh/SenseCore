`timescale 1ns/1ps

module half_adder_tb;

reg A, B;
wire Sum, Carry;

integer errors = 0;
integer tests = 0;

half_adder uut (
    .A(A),
    .B(B),
    .Sum(Sum),
    .Carry(Carry)
);

task check_result;
    input expected_sum;
    input expected_carry;

    begin
        tests = tests + 1;

        if (Sum === expected_sum && Carry === expected_carry) begin
            $display("PASS: A=%b B=%b | Sum=%b Carry=%b",
                     A, B, Sum, Carry);
        end
        else begin
            $display("FAIL: A=%b B=%b | Sum=%b Carry=%b",
                     A, B, Sum, Carry);
            errors = errors + 1;
        end
    end
endtask

initial begin

    $dumpfile("half_adder.vcd");
    $dumpvars(0, half_adder_tb);

    $display("Starting Half Adder Verification");
    $display("--------------------------------");

    A = 0; B = 0; #10;
    check_result(0, 0);

    A = 0; B = 1; #10;
    check_result(1, 0);

    A = 1; B = 0; #10;
    check_result(1, 0);

    A = 1; B = 1; #10;
    check_result(0, 1);

    $display("--------------------------------");
    $display("Total Tests: %0d", tests);
    $display("Failed Tests: %0d", errors);

    if (errors == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: VERIFICATION FAILED");

    $finish;

end

endmodule