`timescale 1ns/1ps              // Sets simulation time unit to 1ns and precision to 1ps

module traffic_light_tb;

    reg clk;                    // Clock signal (input to the design)
    reg reset;                  // Reset signal (input to the design)

    wire NS_R;                  // North/South Red output
    wire NS_Y;                  // North/South Yellow output
    wire NS_G;                  // North/South Green output

    wire EW_R;                  // East/West Red output
    wire EW_Y;                  // East/West Yellow output
    wire EW_G;                  // East/West Green output

    // Design Under Test (DUT)
    traffic_light dut (
        .clk(clk),              // Connect testbench clock to design clock
        .reset(reset),          // Connect testbench reset to design reset
        .NS_R(NS_R),            // Connect North/South Red output
        .NS_Y(NS_Y),            // Connect North/South Yellow output
        .NS_G(NS_G),            // Connect North/South Green output
        .EW_R(EW_R),            // Connect East/West Red output
        .EW_Y(EW_Y),            // Connect East/West Yellow output
        .EW_G(EW_G)             // Connect East/West Green output
    );

    // Clock generation
    always #5 clk = ~clk;       // Toggle clock every 5ns (10ns clock period)

    // Waveform generation
    initial begin
        $dumpfile("dump.vcd");  // Creates a VCD file to store simulation waveforms
        $dumpvars(0, traffic_light_tb); // Records all signals inside the testbench
    end

    // Test sequence
    initial begin
        clk = 1'b0;             // Initially set clock to 0
        reset = 1'b1;           // Initially activate reset

        #12 reset = 1'b0;       // After 12ns, deactivate reset

        #200;                   // Wait for another 200ns to observe FSM operation

        $finish;                // Stop the simulation
    end

endmodule
