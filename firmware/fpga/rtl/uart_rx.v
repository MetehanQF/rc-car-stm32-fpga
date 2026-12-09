// 8N1 UART receiver. Each bit is sampled once at its centre, which is plenty
// at 115200 baud with a clock in the tens of MHz.
module uart_rx #(
    parameter integer CLK_HZ = 50_000_000,
    parameter integer BAUD   = 115_200
) (
    input  wire       clk,
    input  wire       rst,
    input  wire       rx,
    output reg  [7:0] data,
    output reg        valid,     // one-cycle pulse per correctly framed byte
    output reg        frame_err  // one-cycle pulse when a byte is dropped (stop bit low), v2.1
);
    localparam integer BIT_TICKS  = CLK_HZ / BAUD;
    localparam integer HALF_TICKS = BIT_TICKS / 2;
    localparam integer CW         = $clog2(BIT_TICKS + 1);

    localparam IDLE = 2'd0, START = 2'd1, DATA = 2'd2, STOP = 2'd3;

    // rx comes from another board: synchronise before use
    reg [1:0] sync = 2'b11;
    wire      rxd  = sync[1];
    always @(posedge clk) sync <= {sync[0], rx};

    reg [1:0]    state = IDLE;
    reg [CW-1:0] cnt   = 0;
    reg [2:0]    bitn  = 0;
    reg [7:0]    shift = 0;

    always @(posedge clk) begin
        valid     <= 1'b0;
        frame_err <= 1'b0;
        if (rst) begin
            state <= IDLE;
            cnt   <= 0;
        end else case (state)
            IDLE:
                if (!rxd) begin
                    state <= START;
                    cnt   <= 0;
                end
            START:
                if (cnt == HALF_TICKS - 1) begin
                    cnt <= 0;
                    // still low at mid-bit: a real start bit, not a glitch
                    if (!rxd) begin
                        state <= DATA;
                        bitn  <= 0;
                    end else
                        state <= IDLE;
                end else
                    cnt <= cnt + 1'b1;
            DATA:
                if (cnt == BIT_TICKS - 1) begin
                    cnt   <= 0;
                    shift <= {rxd, shift[7:1]};      // LSB first
                    if (bitn == 3'd7) state <= STOP;
                    else              bitn  <= bitn + 1'b1;
                end else
                    cnt <= cnt + 1'b1;
            STOP:
                if (cnt == BIT_TICKS - 1) begin
                    cnt   <= 0;
                    state <= IDLE;
                    // framing error (stop bit low) drops the byte and is reported,
                    // so the parser can reject the whole line (v2.1)
                    if (rxd) begin
                        data  <= shift;
                        valid <= 1'b1;
                    end else
                        frame_err <= 1'b1;
                end else
                    cnt <= cnt + 1'b1;
        endcase
    end
endmodule
