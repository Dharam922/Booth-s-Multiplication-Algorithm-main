module top(input signed [7:0] a, b, output signed [15:0] z);
    boothmul uut(.a(a), .b(b), .c(z));
endmodule
