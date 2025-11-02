module booth_substep(
    input wire signed [7:0] a, Q,
    input wire signed q0,
    input wire signed [7:0] m,
    output reg signed [7:0] f8, l8,
    output reg cq0
);
    wire [7:0] addam, subam;
    Adder myadd(a, m, addam);
    subtractor mysub(a, m, subam);

    always @(*) begin
        if(Q[0] == q0) begin
            cq0 = Q[0];
            l8 = Q >> 1;
            l8[7] = a[0];
            f8 = a >> 1;
            if (a[7] == 1) f8[7] = 1;
        end
        else if(Q[0] == 1 && q0 == 0) begin
            cq0 = Q[0];
            l8 = Q >> 1;
            l8[7] = subam[0];
            f8 = subam >> 1;
            if (subam[7] == 1) f8[7] = 1;
        end
        else begin
            cq0 = Q[0];
            l8 = Q >> 1;
            l8[7] = addam[0];
            f8 = addam >> 1;
            if (addam[7] == 1) f8[7] = 1;
        end
    end
endmodule
