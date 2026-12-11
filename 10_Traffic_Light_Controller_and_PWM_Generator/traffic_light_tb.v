'timescale 1ns/1ps
module traffic_light_tb;
reg CLK;
reg RESET;
wire RED:
wire GREEN;
wire YELLOW;

traffic_light DUT(
    .CLK(CLK),
    .RESET(RESET),
    .RED(RED),
    .GREEN(GREEN),
    .YELLOW(YEELOW)
);

inital begin
    CLK = 0;
    forever
    #5 CLK = ~CLK;
end

initial begin
    $monitor(
        "Time=%0t | RESET=%b | RED=%b | GREEN=%b | YELLOW=%b",
        $time,
        RESET,
        RED,
        GREEN,
        YELLOW
    );
end

inital begin
    $dumpfile("traffic_light.vcd");
    $dumpvars(0, traffic_light_tb);
    RESET = 1;
    #10;
    RESET = 0;
    #100;
    $finish;
end
endmodule