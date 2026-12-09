// Parses "x,y\n" lines of ASCII decimal, each value 0..4095 (ESP32 12-bit ADC).
// Anything malformed drops the whole line, so a corrupted packet never
// reaches the motors. '\r' is ignored so "x,y\r\n" also works. A UART framing
// error (err) marks the current line bad as well (v2.1).
module cmd_parser (
    input  wire        clk,
    input  wire        rst,
    input  wire [7:0]  data,
    input  wire        valid,
    input  wire        err,             // UART framing error: a byte of this line was lost (v2.1)
    output reg  [11:0] x = 12'd2048,
    output reg  [11:0] y = 12'd2048,
    output reg         cmd_valid       // one-cycle pulse per accepted line
);
    reg [13:0] acc   = 0;    // value being typed, at most 4 digits
    reg [2:0]  ndig  = 0;
    reg        in_y  = 0;    // comma seen
    reg [11:0] x_tmp = 0;
    // Starts "bad": the first line after power-up may be a tail picked up
    // mid-stream (e.g. "48,3000" out of "2048,3000"), so it is discarded.
    reg        bad   = 1'b1;

    wire       is_digit = (data >= "0") && (data <= "9");
    wire [3:0] digit    = data[3:0];

    always @(posedge clk) begin
        cmd_valid <= 1'b0;
        if (rst) begin
            acc  <= 0;
            ndig <= 0;
            in_y <= 1'b0;
            bad  <= 1'b1;
        end else if (err) begin
            // A dropped byte could leave a well-formed but wrong number
            // ("2048,4095" -> "2048,095"), so the whole line is discarded.
            bad <= 1'b1;
        end else if (valid) begin
            if (is_digit) begin
                if (ndig == 3'd4)
                    bad <= 1'b1;
                else begin
                    acc  <= acc * 14'd10 + digit;
                    ndig <= ndig + 1'b1;
                end
            end else if (data == ",") begin
                if (in_y || ndig == 0 || acc > 14'd4095)
                    bad <= 1'b1;
                else begin
                    x_tmp <= acc[11:0];
                    in_y  <= 1'b1;
                end
                acc  <= 0;
                ndig <= 0;
            end else if (data == "\n") begin
                if (!bad && in_y && ndig != 0 && acc <= 14'd4095) begin
                    x         <= x_tmp;
                    y         <= acc[11:0];
                    cmd_valid <= 1'b1;
                end
                acc  <= 0;
                ndig <= 0;
                in_y <= 1'b0;
                bad  <= 1'b0;
            end else if (data != 8'h0D)      // '\r': Verilog-2001 has no "\r" escape
                bad <= 1'b1;
        end
    end
endmodule
