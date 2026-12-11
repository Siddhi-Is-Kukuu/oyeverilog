module moore_1011 (
    input CLK,
    input RESET,
    input X,
    output reg Z,
    output reg [2:0] STATE
);

    reg [2:0] NEXT_STATE;

    parameter S0 = 3'b000;
    parameter S1 = 3'b001;
    parameter S2 = 3'b010;
    parameter S3 = 3'b011;
    parameter S4 = 3'b100;

    always @(posedge CLK) begin
        if (RESET)
            STATE <= S0;
        else
            STATE <= NEXT_STATE;
    end

    always @(*) begin
        case (STATE)

            S0:
                if (X == 1'b1)
                    NEXT_STATE = S1;
                else
                    NEXT_STATE = S0;

            S1:
                if (X == 1'b0)
                    NEXT_STATE = S2;
                else
                    NEXT_STATE = S1;

            S2:
                if (X == 1'b1)
                    NEXT_STATE = S3;
                else
                    NEXT_STATE = S0;

            S3:
                if (X == 1'b1)
                    NEXT_STATE = S4;
                else
                    NEXT_STATE = S2;

            S4:
                if (X == 1'b0)
                    NEXT_STATE = S2;
                else
                    NEXT_STATE = S1;

            default:
                NEXT_STATE = S0;

        endcase
    end

    always @(*) begin
        if (STATE == S4)
            Z = 1'b1;
        else
            Z = 1'b0;
    end

endmodule

        
             
        
