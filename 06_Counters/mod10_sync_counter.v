module mod10_sync_counter (
    input CLK,
    input RESET,
    output reg [3:0] Q
);

    reg [3:0] T;

    always @(*) begin
        T[0] = 1'b1;
        T[1] = Q[0];
        T[2] = Q[1] & Q[0];
        T[3] = Q[2] & Q[1] & Q[0];
    end

    always @(posedge CLK) begin
        if (RESET)
            Q <= 4'b0000;
        else if (Q == 4'b1001)
            Q <= 4'b0000;
        else begin
            Q[0] <= Q[0] ^ T[0];
            Q[1] <= Q[1] ^ T[1];
            Q[2] <= Q[2] ^ T[2];
            Q[3] <= Q[3] ^ T[3];
        end
    end

endmodule