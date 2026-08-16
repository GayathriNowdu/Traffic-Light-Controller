`timescale 1ns/1ps

module traffic_light_tb;

    reg clk;
    reg reset;

    wire NS_R;
    wire NS_Y;
    wire NS_G;

    wire EW_R;
    wire EW_Y;
    wire EW_G;

    // Design Under Test
    traffic_light dut (
        .clk(clk),
        .reset(reset),
        .NS_R(NS_R),
        .NS_Y(NS_Y),
        .NS_G(NS_G),
        .EW_R(EW_R),
        .EW_Y(EW_Y),
        .EW_G(EW_G)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Waveform generation
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, traffic_light_tb);
    end

    // Test sequence
    initial begin
        clk = 1'b0;
        reset = 1'b1;

        #12 reset = 1'b0;

        #200;

        $finish;
    end

endmodule