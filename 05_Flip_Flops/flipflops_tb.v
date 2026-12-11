`timescale 1ns/1ps

module flipflops_tb;

reg CLK, RESET;
reg S, R, J, K, D, T;
wire Q_SR, Q_JK, Q_D, Q_T;

sr_ff SR1(
    .S(S),
    .R(R),
    .CLK(CLK),
    .RESET(RESET),
    .Q(Q_SR)
);

jk_ff JK1(
    .J(J),
    .K(K),
    .CLK(CLK),
    .RESET(RESET),
    .Q(Q_JK)
);

d_ff D1(
    .D(D),
    .CLK(CLK),
    .RESET(RESET),
    .Q(Q_D)
);

t_ff T1(
    .T(T),
    .CLK(CLK),
    .RESET(RESET),
    .Q(Q_T)
);

initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;
end

initial begin
    $dumpfile("flipflops.vcd");
    $dumpvars(0, flipflops_tb);

    $display("Time CLK RESET | S R Q_SR | J K Q_JK | D Q_D | T Q_T");
    $monitor("%4t   %b    %b   | %b %b  %b   | %b %b  %b    | %b %b  | %b %b",
             $time, CLK, RESET,
             S, R, Q_SR,
             J, K, Q_JK,
             D, Q_D,
             T, Q_T);

    RESET = 1;
    S = 0;
    R = 0;
    J = 0;
    K = 0;
    D = 0;
    T = 0;

    #12;
    RESET = 0;

    S = 1; R = 0;
    J = 1; K = 0;
    D = 1;
    T = 1;
    #10;

    S = 0; R = 0;
    J = 0; K = 0;
    D = 0;
    T = 0;
    #10;

    S = 0; R = 1;
    J = 0; K = 1;
    D = 1;
    T = 1;
    #10;

    S = 0; R = 0;
    J = 1; K = 1;
    D = 0;
    T = 1;
    #20;

    $display("Simulation completed successfully.");
    $finish;
end

endmodule
