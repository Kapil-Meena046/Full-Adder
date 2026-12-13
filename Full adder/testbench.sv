// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module tb_full_adder;

    reg A;
    reg B;
    reg Cin;

    wire Sum;
    wire Cout;

    integer pass_count;
    integer fail_count;

    full_adder uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("full_adder.vcd");
        $dumpvars(0, tb_full_adder);

        pass_count = 0;
        fail_count = 0;

        A = 0; B = 0; Cin = 0;
        #10;
        check_result(0, 0);

        A = 0; B = 0; Cin = 1;
        #10;
        check_result(1, 0);

        A = 0; B = 1; Cin = 0;
        #10;
        check_result(1, 0);

        A = 0; B = 1; Cin = 1;
        #10;
        check_result(0, 1);

        A = 1; B = 0; Cin = 0;
        #10;
        check_result(1, 0);

        A = 1; B = 0; Cin = 1;
        #10;
        check_result(0, 1);

        A = 1; B = 1; Cin = 0;
        #10;
        check_result(0, 1);

        A = 1; B = 1; Cin = 1;
        #10;
        check_result(1, 1);

        $display("------------------------------");
        $display("SIMULATION SUMMARY");
        $display("PASS COUNT = %0d", pass_count);
        $display("FAIL COUNT = %0d", fail_count);
        $display("------------------------------");

        $finish;
    end

    task check_result;
        input expected_sum;
        input expected_carry;

        begin
            if ((Sum === expected_sum) &&
                (Cout === expected_carry)) begin

                $display("PASS: A=%b B=%b Cin=%b Sum=%b Cout=%b",
                         A, B, Cin, Sum, Cout);

                pass_count = pass_count + 1;
            end
            else begin
                $display("FAIL: A=%b B=%b Cin=%b Sum=%b Cout=%b",
                         A, B, Cin, Sum, Cout);

                fail_count = fail_count + 1;
            end
        end
    endtask

endmodule