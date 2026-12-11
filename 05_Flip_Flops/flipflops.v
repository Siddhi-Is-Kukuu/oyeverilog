

// SR Flip-Flop
module sr_ff(
    input S,
    input R,
    input CLK,
    input RESET,
    output reg Q
);

always @(posedge CLK) begin
    if (RESET)
        Q <= 0;
    else begin
        case ({S, R})
            2'b00: Q <= Q;    
            2'b01: Q <= 0;    
            2'b10: Q <= 1;    
            2'b11: Q <= 1'bx; 
        endcase
    end
end

endmodule


module jk_ff(
    input J,
    input K,
    input CLK,
    input RESET,
    output reg Q
);

always @(posedge CLK) begin
    if (RESET)
        Q <= 0;
    else begin
        case ({J, K})
            2'b00: Q <= Q;    
            2'b01: Q <= 0;  
            2'b10: Q <= 1;
            2'b11: Q <= ~Q;  
        endcase
    end
end

endmodule


module d_ff(
    input D,
    input CLK,
    input RESET,
    output reg Q
);

always @(posedge CLK) begin
    if (RESET)
        Q <= 0;
    else
        Q <= D;
end

endmodule


module t_ff(
    input T,
    input CLK,
    input RESET,
    output reg Q
);

always @(posedge CLK) begin
    if (RESET)
        Q <= 0;
    else if (T)
        Q <= ~Q;  
    else
        Q <= Q;   
end

endmodule
