module full_subtractor (
    input A,
    input B,
    input Bin,
    output Difference,
    output Borrow
);

    // Difference output
    assign Difference = A ^ B ^ Bin;

    // Borrow output
    assign Borrow = (~A & B) | (~A & Bin) | (B & Bin);

endmodule