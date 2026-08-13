`timescale 1ns/1ps

module tb_full_subtractor;

    reg A;
    reg B;
    reg Bin;

    wire Difference;
    wire Borrow;

    // Instantiate Full Subtractor
    full_subtractor uut (
        .A(A),
        .B(B),
        .Bin(Bin),
        .Difference(Difference),
        .Borrow(Borrow)
    );

    // Generate waveform file
    initial begin
        $dumpfile("full_subtractor.vcd");
        $dumpvars(0, tb_full_subtractor);
    end

    // Test all 8 combinations
    initial begin

        $monitor(
            "Time = %0t | A = %b | B = %b | Bin = %b | Difference = %b | Borrow = %b",
            $time, A, B, Bin, Difference, Borrow
        );

        A = 0; B = 0; Bin = 0;
        #10;

        A = 0; B = 0; Bin = 1;
        #10;

        A = 0; B = 1; Bin = 0;
        #10;

        A = 0; B = 1; Bin = 1;
        #10;

        A = 1; B = 0; Bin = 0;
        #10;

        A = 1; B = 0; Bin = 1;
        #10;

        A = 1; B = 1; Bin = 0;
        #10;

        A = 1; B = 1; Bin = 1;
        #10;

        $finish;
    end

endmodule