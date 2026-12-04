`timescale 1ns/1ps

module full_adder_tb;

reg A, B, Cin;
wire Sum, Cout;

integer errors = 0;
integer tests = 0;

full_adder uut(
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

task check_result;
    input expected_sum;
    input expected_carry;

    begin
        tests = tests + 1;

        if (Sum === expected_sum && Cout === expected_carry)
            $display("PASS: A=%b B=%b Cin=%b | Sum=%b Cout=%b",
                     A, B, Cin, Sum, Cout);
        else begin
            $display("FAIL: A=%b B=%b Cin=%b | Sum=%b Cout=%b",
                     A, B, Cin, Sum, Cout);
            errors = errors + 1;
        end
    end
endtask

initial begin

    $dumpfile("full_adder.vcd");
    $dumpvars(0, full_adder_tb);

    $display("Starting Full Adder Verification");
    $display("--------------------------------");

    A=0; B=0; Cin=0; #10; check_result(0,0);
    A=0; B=0; Cin=1; #10; check_result(1,0);
    A=0; B=1; Cin=0; #10; check_result(1,0);
    A=0; B=1; Cin=1; #10; check_result(0,1);
    A=1; B=0; Cin=0; #10; check_result(1,0);
    A=1; B=0; Cin=1; #10; check_result(0,1);
    A=1; B=1; Cin=0; #10; check_result(0,1);
    A=1; B=1; Cin=1; #10; check_result(1,1);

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
