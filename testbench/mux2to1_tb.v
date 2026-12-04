`timescale 1ns/1ps

module mux2to1_tb;

reg A, B, S;
wire Y;

integer errors = 0;
integer tests = 0;

mux2to1 uut (
    .A(A),
    .B(B),
    .S(S),
    .Y(Y)
);

task check_result;
    input expected;

    begin
        tests = tests + 1;

        if (Y === expected)
            $display("PASS: S=%b A=%b B=%b | Y=%b", S, A, B, Y);
        else begin
            $display("FAIL: S=%b A=%b B=%b | Y=%b", S, A, B, Y);
            errors = errors + 1;
        end
    end
endtask

initial begin

    $dumpfile("mux2to1.vcd");
    $dumpvars(0, mux2to1_tb);

    $display("Starting 2:1 MUX Verification");
    $display("--------------------------------");

    S=0; A=0; B=0; #10; check_result(0);
    S=0; A=0; B=1; #10; check_result(0);
    S=0; A=1; B=0; #10; check_result(1);
    S=0; A=1; B=1; #10; check_result(1);

    S=1; A=0; B=0; #10; check_result(0);
    S=1; A=0; B=1; #10; check_result(1);
    S=1; A=1; B=0; #10; check_result(0);
    S=1; A=1; B=1; #10; check_result(1);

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
