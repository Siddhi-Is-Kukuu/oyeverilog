module alu (
    input [3:0] A,
    input [3:0] B,
    input [2:0] OP,
    output reg [3:0] Y,
    output reg CARRY,
    output reg ZERO
);

    reg [4:0] TEMP;

    always @(*) begin

        Y = 4'b0000;
        CARRY = 1'b0;
        TEMP = 5'b00000;

        case (OP)

            3'b000: begin
                TEMP = A + B;
                Y = TEMP[3:0];
                CARRY = TEMP[4];
            end

            3'b001: begin
                Y = A - B;

                if (A < B)
                    CARRY = 1'b1;
                else
                    CARRY = 1'b0;
            end

            3'b010: begin
                Y = A & B;
            end

            3'b011: begin
                Y = A | B;
            end

            3'b100: begin
                Y = A ^ B;
            end

            3'b101: begin
                Y = ~A;
            end

            3'b110: begin
                TEMP = A + 1'b1;
                Y = TEMP[3:0];
                CARRY = TEMP[4];
            end

            3'b111: begin
                Y = A - 1'b1;

                if (A == 0)
                    CARRY = 1'b1;
                else
                    CARRY = 1'b0;
            end

            default: begin
                Y = 4'b0000;
                CARRY = 1'b0;
            end

        endcase

        if (Y == 4'b0000)
            ZERO = 1'b1;
        else
            ZERO = 1'b0;

    end

endmodule


