module full_adder_behavioral(
    input A,
    input B,
    input Cin,
    output reg Sum,
    output reg Cout
);

always @(*) begin

    {Cout, Sum} = {1'b0, A} + {1'b0, B} + Cin;

end

endmodule