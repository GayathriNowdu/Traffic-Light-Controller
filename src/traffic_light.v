module traffic_light (
    input clk,                  // Clock signal
    input reset,                // Resets the entire system

    // North/South lights
    output reg NS_R,            // North/South Red light
    output reg NS_Y,            // North/South Yellow light
    output reg NS_G,            // North/South Green light

    // East/West lights
    output reg EW_R,            // East/West Red light
    output reg EW_Y,            // East/West Yellow light
    output reg EW_G             // East/West Green light
);

    // FSM states
    parameter S0 = 2'b00;       // State 0: North/South Green, East/West Red
    parameter S1 = 2'b01;       // State 1: North/South Yellow, East/West Red
    parameter S2 = 2'b10;       // State 2: North/South Red, East/West Green
    parameter S3 = 2'b11;       // State 3: North/South Red, East/West Yellow

    reg [1:0] current_state;    // Stores the present state of the FSM
    reg [1:0] next_state;       // Stores the next state of the FSM

    // Timer
    reg [2:0] count;            // Counts clock cycles in the current state
    reg [2:0] state_limit;      // Stores how many clock cycles a state needs
    reg timer_done;             // Becomes 1 when the state duration is completed

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= S0;        // On reset, start from State S0
        else
            current_state <= next_state; // Update current state to next state at clock edge
    end

    // State duration
    always @(*) begin
        case (current_state)             // Check the current state
            S0: state_limit = 3'd5;      // S0 stays for 5 clock cycles
            S1: state_limit = 3'd2;      // S1 stays for 2 clock cycles
            S2: state_limit = 3'd5;      // S2 stays for 5 clock cycles
            S3: state_limit = 3'd2;      // S3 stays for 2 clock cycles
            default: state_limit = 3'd5; // Default duration is 5 clock cycles
        endcase
    end

    // Timer
    always @(*) begin
        if (count == state_limit - 1)   // Check whether the required count is reached,cause it will start from 0,for 10(0 to 9)
            timer_done = 1'b1;          // Timer completed
        else
            timer_done = 1'b0;          // Timer is still running
    end

    // Counter
    always @(posedge clk or posedge reset) begin
        if (reset)
            count <= 3'd0;              // Reset counter to zero
        else if (timer_done)
            count <= 3'd0;              // Reset counter when state duration is completed
        else
            count <= count + 3'd1;      // Increment counter by 1 at every clock edge
    end

    // Next-state logic
    always @(*) begin
        next_state = current_state;     // By default, remain in the current state

        case (current_state)            // Check the current state
            S0: if (timer_done) next_state = S1; // After 5 cycles, move to S1
            S1: if (timer_done) next_state = S2; // After 2 cycles, move to S2
            S2: if (timer_done) next_state = S3; // After 5 cycles, move to S3
            S3: if (timer_done) next_state = S0; // After 2 cycles, return to S0
            default: next_state = S0;   // If invalid state, return to S0
        endcase
    end

    // Output logic
    always @(*) begin

        NS_R = 1'b0;                    // Initially turn OFF North/South Red
        NS_Y = 1'b0;                    // Initially turn OFF North/South Yellow
        NS_G = 1'b0;                    // Initially turn OFF North/South Green

        EW_R = 1'b0;                    // Initially turn OFF East/West Red
        EW_Y = 1'b0;                    // Initially turn OFF East/West Yellow
        EW_G = 1'b0;                    // Initially turn OFF East/West Green

        case (current_state)            // Set lights based on current state

            S0: begin
                NS_G = 1'b1;            // Turn ON North/South Green
                EW_R = 1'b1;            // Turn ON East/West Red
            end

            S1: begin
                NS_Y = 1'b1;            // Turn ON North/South Yellow
                EW_R = 1'b1;            // Turn ON East/West Red
            end

            S2: begin
                NS_R = 1'b1;            // Turn ON North/South Red
                EW_G = 1'b1;            // Turn ON East/West Green
            end

            S3: begin
                NS_R = 1'b1;            // Turn ON North/South Red
                EW_Y = 1'b1;            // Turn ON East/West Yellow
            end

            default: begin
                NS_R = 1'b1;            // Turn ON North/South Red
                EW_R = 1'b1;            // Turn ON East/West Red
            end
        endcase
    end

endmodule
