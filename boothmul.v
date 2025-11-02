module boothmul(input signed [7:0] a, b, output signed [15:0] c);
    wire signed [7:0] Q1,Q2,Q3,Q4,Q5,Q6,Q7;
    wire signed [7:0] A1,A2,A3,A4,A5,A6,A7;
    wire signed [7:0] q0;
    wire qout;

    booth_substep step1(8'b00000000, a, 1'b0, b, A1, Q1, q0[1]);
    booth_substep step2(A1, Q1, q0[1], b, A2, Q2, q0[2]);
    booth_substep step3(A2, Q2, q0[2], b, A3, Q3, q0[3]);
    booth_substep step4(A3, Q3, q0[3], b, A4, Q4, q0[4]);
    booth_substep step5(A4, Q4, q0[4], b, A5, Q5, q0[5]);
    booth_substep step6(A5, Q5, q0[5], b, A6, Q6, q0[6]);
    booth_substep step7(A6, Q6, q0[6], b, A7, Q7, q0[7]);
    booth_substep step8(A7, Q7, q0[7], b, c[15:8], c[7:0], qout);
endmodule
