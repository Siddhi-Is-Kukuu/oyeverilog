`timescale 1ns/1ps

module tb_up_down_counter;
    reg CLK;
    reg UP;
    reg DOWN;
    wire [3:0] Q;

    up_down_counter DUT (
        .CLK(CLK),
        .UP(UP),
        .DOWN(DOWN),
        .Q(Q)
    );

    initial begin
        CLK = 1'b0;
        forever #5 CLK = ~CLK;
    end

    initial begin
        $dumpfile("up_down_counter.vcd");
        $dumpvars(0, tb_up_down_counter);
    end

    initial begin
        UP = 1'b0;
        DOWN = 1'b0;
        DUT.Q = 4'b0000;
        $monitor("Time = %0t | CLK = %b | UP = %b | DOWN = %b | Q = %b",
                 $time, CLK, UP, DOWN, Q);

        #10;

        UP = 1'b1;
        DOWN = 1'b0;

        #80;

        UP = 1'b0;
        DOWN = 1'b1;

        #80;

        UP = 1'b0;
        DOWN = 1'b0;

        #30;

        $finish;
    end

endmodule