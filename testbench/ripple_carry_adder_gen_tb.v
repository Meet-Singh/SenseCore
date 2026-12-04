`timescale 1ns/1ps

module ripple_carry_adder_gen_tb;

reg [3:0] A;
reg [3:0] B;

wire [3:0] Sum;
wire Cout;

reg [4:0] expected;

integer i, j;
integer errors = 0;
integer tests = 0;

ripple_carry_adder_gen uut(
    .A(A),
    .B(B),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin

    $dumpfile("ripple_carry_adder_gen.vcd");
    $dumpvars(0, ripple_carry_adder_gen_tb);

    $display("Starting Generate Loop Ripple Carry Adder Verification");
    $display("-------------------------------------------------------");

    for (i = 0; i < 16; i = i + 1) begin

        for (j = 0; j < 16; j = j + 1) begin

            A = i;
            B = j;

            expected = A + B;

            #10;

            tests = tests + 1;

            if ({Cout, Sum} === expected)
                $display("PASS: A=%d B=%d | Result=%d",
                         A, B, {Cout, Sum});
            else begin
                $display("FAIL: A=%d B=%d | Expected=%d Actual=%d",
                         A, B, expected, {Cout, Sum});

                errors = errors + 1;
            end

        end

    end

    $display("-------------------------------------------------------");
    $display("Total Tests: %0d", tests);
    $display("Failed Tests: %0d", errors);

    if (errors == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: VERIFICATION FAILED");

    $finish;

end

endmodule