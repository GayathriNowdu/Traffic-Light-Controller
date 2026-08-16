module traffic_light (
    input clk,
    input reset,

    // North/South lights
    output reg NS_R,
    output reg NS_Y,
    output reg NS_G,

    // East/West lights
    output reg EW_R,
    output reg EW_Y,
    output reg EW_G
);

    // FSM states
    parameter S0 = 2'b00;
    parameter S1 = 2'b01;
    parameter S2 = 2'b10;
    parameter S3 = 2'b11;

    reg [1:0] current_state;
    reg [1:0] next_state;

    // Timer
    reg [2:0] count;
    reg [2:0] state_limit;
    reg timer_done;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= S0;
        else
            current_state <= next_state;
    end

    // State duration
    always @(*) begin
        case (current_state)
            S0: state_limit = 3'd5;
            S1: state_limit = 3'd2;
            S2: state_limit = 3'd5;
            S3: state_limit = 3'd2;
            default: state_limit = 3'd5;
        endcase
    end

    // Timer
    always @(*) begin
        if (count == state_limit - 1)
            timer_done = 1'b1;
        else
            timer_done = 1'b0;
    end

    // Counter
    always @(posedge clk or posedge reset) begin
        if (reset)
            count <= 3'd0;
        else if (timer_done)
            count <= 3'd0;
        else
            count <= count + 3'd1;
    end

    // Next-state logic
    always @(*) begin
        next_state = current_state;

        case (current_state)
            S0: if (timer_done) next_state = S1;
            S1: if (timer_done) next_state = S2;
            S2: if (timer_done) next_state = S3;
            S3: if (timer_done) next_state = S0;
            default: next_state = S0;
        endcase
    end

    // Output logic
    always @(*) begin

        NS_R = 1'b0;
        NS_Y = 1'b0;
        NS_G = 1'b0;

        EW_R = 1'b0;
        EW_Y = 1'b0;
        EW_G = 1'b0;

        case (current_state)
            S0: begin
                NS_G = 1'b1;
                EW_R = 1'b1;
            end

            S1: begin
                NS_Y = 1'b1;
                EW_R = 1'b1;
            end

            S2: begin
                NS_R = 1'b1;
                EW_G = 1'b1;
            end

            S3: begin
                NS_R = 1'b1;
                EW_Y = 1'b1;
            end

            default: begin
                NS_R = 1'b1;
                EW_R = 1'b1;
            end
        endcase
    end

endmodule