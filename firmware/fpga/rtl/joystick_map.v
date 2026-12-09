// Raw 12-bit joystick axis -> signed duty in [-OUT_MAX, OUT_MAX].
// Inside the deadzone the output is exactly 0, so a resting stick means stop
// rather than crawl. Port of joystick_to_pwm() from the STM32 firmware.
module joystick_map #(
    parameter integer CENTER   = 2048,
    parameter integer DEADZONE = 200,
    parameter integer OUT_MAX  = 2500
) (
    input  wire               clk,
    input  wire        [11:0] raw,
    output reg  signed [15:0] out = 0
);
    // Separate Q12 gains per side, rounded up, so an off-centre stick still
    // reaches full scale both ways; the clamp below absorbs the overshoot.
    localparam integer SPAN_POS = 4095 - CENTER - DEADZONE;
    localparam integer SPAN_NEG = CENTER - DEADZONE;
    localparam integer K_POS    = (OUT_MAX * 4096 + SPAN_POS - 1) / SPAN_POS;
    localparam integer K_NEG    = (OUT_MAX * 4096 + SPAN_NEG - 1) / SPAN_NEG;

    wire        neg    = raw < CENTER;
    wire [11:0] mag    = neg ? CENTER - raw : raw - CENTER;
    wire [11:0] over   = (mag > DEADZONE) ? mag - DEADZONE : 12'd0;
    wire [31:0] scaled = (over * (neg ? K_NEG : K_POS)) >> 12;
    wire [15:0] duty   = (scaled > OUT_MAX) ? OUT_MAX : scaled[15:0];

    always @(posedge clk)
        out <= neg ? -$signed(duty) : $signed(duty);
endmodule
