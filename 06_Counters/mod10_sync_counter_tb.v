`timescale 1ns/1ps

module tb_mod10_sync_counter;

    reg CLK;
    reg RESET;
    wire [3:0] Q;

    mod10_sync_counter DUT (
        .CLK(CLK),
        .RESET(RESET),
        .Q(Q)
    );

    initial begin
        CLK = 1'b0;
        forever #5 CLK = ~CLK;
    end

    initial begin
        $dumpfile("mod10_sync_counter.vcd");
        $dumpvars(0, tb_mod10_sync_counter);
    end

    initial begin
        RESET = 1'b1;

        #10;

        RESET = 1'b0;

        #120;

        $finish;
    end

    initial begin
        $monitor("Time=%0t | CLK=%b | RESET=%b | Q=%b",
                 $time, CLK, RESET, Q);
    end

endmodule