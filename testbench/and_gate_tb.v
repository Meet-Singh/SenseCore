`timescale 1ns/1ps

module and_gate_tb;

reg A, B;
wire Y;

integer errors = 0;
integer tests = 0;

and_gate uut (
    .A(A),
    .B(B),
    .Y(Y)
);

initial begin

    $dumpfile("and_gate.vcd");
    $dumpvars(0, and_gate_tb);

    $display("Starting AND Gate Verification");

    A = 0; B = 0; #10;
    tests = tests + 1;
    if (Y === 0)
        $display("PASS: A=0 B=0 Y=0");
    else begin
        $display("FAIL: A=0 B=0 Y=%b", Y);
        errors = errors + 1;
    end

    A = 0; B = 1; #10;
    tests = tests + 1;
    if (Y === 0)
        $display("PASS: A=0 B=1 Y=0");
    else begin
        $display("FAIL: A=0 B=1 Y=%b", Y);
        errors = errors + 1;
    end

    A = 1; B = 0; #10;
    tests = tests + 1;
    if (Y === 0)
        $display("PASS: A=1 B=0 Y=0");
    else begin
        $display("FAIL: A=1 B=0 Y=%b", Y);
        errors = errors + 1;
    end

    A = 1; B = 1; #10;
    tests = tests + 1;
    if (Y === 1)
        $display("PASS: A=1 B=1 Y=1");
    else begin
        $display("FAIL: A=1 B=1 Y=%b", Y);
        errors = errors + 1;
    end

    $display("-----------------------------");
    $display("Total Tests: %0d", tests);
    $display("Failed Tests: %0d", errors);

    if (errors == 0)
        $display("ALL TESTS PASSED");
    else
        $display("VERIFICATION FAILED");

    $finish;

end

endmodule
