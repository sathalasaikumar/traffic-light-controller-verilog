// Traffic light controller: 4-state Moore FSM (plain Verilog-2001)
// Light encoding: 00 = Red, 01 = Yellow, 10 = Green
module traffic_light_controller (
    input            clk,
    input            reset,            // asynchronous, active high
    output reg [1:0] NS_light,         // North-South
    output reg [1:0] EW_light          // East-West
);

    localparam [1:0] NS_GREEN_EW_RED    = 2'b00,
                     NS_YELLOW_EW_RED   = 2'b01,
                     NS_RED_EW_GREEN    = 2'b10,
                     NS_RED_EW_YELLOW   = 2'b11;

    localparam [1:0] RED = 2'b00, YELLOW = 2'b01, GREEN = 2'b10;

    reg [1:0] state, next_state;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) state <= NS_GREEN_EW_RED;
        else       state <= next_state;
    end

    // Next-state logic
    always @(*) begin
        case (state)
            NS_GREEN_EW_RED:  next_state = NS_YELLOW_EW_RED;
            NS_YELLOW_EW_RED: next_state = NS_RED_EW_GREEN;
            NS_RED_EW_GREEN:  next_state = NS_RED_EW_YELLOW;
            NS_RED_EW_YELLOW: next_state = NS_GREEN_EW_RED;
            default:          next_state = NS_GREEN_EW_RED;
        endcase
    end

    // Output logic (depends only on state)
    always @(*) begin
        case (state)
            NS_GREEN_EW_RED:  begin NS_light = GREEN;  EW_light = RED;    end
            NS_YELLOW_EW_RED: begin NS_light = YELLOW; EW_light = RED;    end
            NS_RED_EW_GREEN:  begin NS_light = RED;    EW_light = GREEN;  end
            NS_RED_EW_YELLOW: begin NS_light = RED;    EW_light = YELLOW; end
            default:          begin NS_light = RED;    EW_light = RED;    end
        endcase
    end

endmodule
