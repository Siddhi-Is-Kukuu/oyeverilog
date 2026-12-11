module async_up_counter (
    input CLK,
    input RESET,
    output reg [3:0] Q
);
    
    always @(negedge CLK or posedge RESET) begin
        if (RESET)
            Q[0] <= 1'b0;
        else
            Q[0] <= ~Q[0];
    end

    always @(negedge Q[0] or posedge RESET) begin
        if (RESET)
            Q[1] <= 1'b0;
        else
            Q[1] <= ~Q[1];
    end

    always @(negedge Q[1] or posedge RESET) begin
        if (RESET)
            Q[2] <= 1'b0;
        else
            Q[2] <= ~Q[2];
    end

    always @(negedge Q[2] or posedge RESET) begin
        if (RESET)
            Q[3] <= 1'b0;
        else
            Q[3] <= ~Q[3];
    end

endmodule