// =============================================================================
// kumanda_alici.v  —  Kişi 3: Bluetooth kumanda alıcısı (ESP32 -> FPGA)
// EEE401 HDL Proje, Grup #2 — Uzaktan kontrollü araç
//
// Akış:
//   uart_rx (R135, 115200 8N1)
//     -> cmd_parser ("x,y\n", x,y = 0..4095)
//     -> (INVERT ise 4095 - deger)
//     -> joystick_map x2 (ölü bölge + ölçekleme, signed ±OUT_MAX)
//     -> TIMEOUT_MS bekçi
//     -> bt_gaz, bt_direksiyon, baglanti_var  (Kişi 1'in surus_secici'sine)
//
// Kurallar: tek saat (clk), senkron aktif-yüksek rst, Verilog-2001, latch yok.
// Süreler CLK_HZ'den hesaplanır; simülasyonda küçük CLK_HZ verilebilir.
// =============================================================================
module kumanda_alici #(
    parameter CLK_HZ     = 50_000_000,
    parameter BAUD       = 115_200,
    parameter TIMEOUT_MS = 300,
    parameter CENTER     = 2048,
    parameter DEADZONE   = 200,
    parameter OUT_MAX    = 2500,
    parameter INVERT_X   = 0,
    parameter INVERT_Y   = 0
)(
    input  wire               clk,
    input  wire               rst,           // aktif-yüksek, senkron
    input  wire               uart_rx,       // ESP32 GPIO17 (TX2) -> R135
    output reg  signed [15:0] bt_gaz,        // + ileri
    output reg  signed [15:0] bt_direksiyon, // + sağ
    output reg                baglanti_var   // son TIMEOUT_MS içinde geçerli satır geldi
);

    // -------------------------------------------------------------------------
    // Bekçi süresi (saat çevrimi). 64 bit ara hesap: 50 MHz * 300 ms taşmasın.
    // -------------------------------------------------------------------------
    localparam [63:0] TIMEOUT_CLK_64 = (64'd1 * CLK_HZ * TIMEOUT_MS) / 1000;
    localparam [31:0] TIMEOUT_CLK    = TIMEOUT_CLK_64[31:0];

    // -------------------------------------------------------------------------
    // 1) UART alıcı
    // -------------------------------------------------------------------------
    wire [7:0] rx_data;
    wire       rx_valid;
    wire       rx_err;      // çerçeve hatası (v2.1)

    uart_rx #(
        .CLK_HZ (CLK_HZ),
        .BAUD   (BAUD)
    ) u_uart_rx (
        .clk   (clk),
        .rst   (rst),
        .rx    (uart_rx),
        .data      (rx_data),
        .valid     (rx_valid),
        .frame_err (rx_err)
    );

    // -------------------------------------------------------------------------
    // 2) "x,y\n" çözücü
    // -------------------------------------------------------------------------
    wire [11:0] cmd_x;
    wire [11:0] cmd_y;
    wire        cmd_valid;

    cmd_parser u_cmd_parser (
        .clk       (clk),
        .rst       (rst),
        .data      (rx_data),
        .valid     (rx_valid),
        .err       (rx_err),
        .x         (cmd_x),
        .y         (cmd_y),
        .cmd_valid (cmd_valid)
    );

    // -------------------------------------------------------------------------
    // 3) Son geçerli satırı tut + isteğe bağlı eksen ters çevirme
    //    Başlangıç/reset ve bağlantı kopukken: joystick ortada (CENTER) -> hız 0.
    // -------------------------------------------------------------------------
    reg [11:0] x_reg;
    reg [11:0] y_reg;

    always @(posedge clk) begin
        if (rst) begin
            x_reg <= CENTER[11:0];
            y_reg <= CENTER[11:0];
        end else if (cmd_valid) begin
            x_reg <= (INVERT_X != 0) ? (12'd4095 - cmd_x) : cmd_x;
            y_reg <= (INVERT_Y != 0) ? (12'd4095 - cmd_y) : cmd_y;
        end else if (!baglanti_var) begin
            // Bağlantı koptu: son komut unutulur. Yeniden bağlanınca joystick_map
            // çıkışı 1 saat boyunca eski komutu taşımasın (v2.1).
            x_reg <= CENTER[11:0];
            y_reg <= CENTER[11:0];
        end
    end

    // -------------------------------------------------------------------------
    // 4) Joystick eşleme (x -> direksiyon, y -> gaz)
    // -------------------------------------------------------------------------
    wire signed [15:0] hiz_x;
    wire signed [15:0] hiz_y;

    joystick_map #(
        .CENTER   (CENTER),
        .DEADZONE (DEADZONE),
        .OUT_MAX  (OUT_MAX)
    ) u_map_x (
        .clk (clk),
        .raw (x_reg),
        .out (hiz_x)
    );

    joystick_map #(
        .CENTER   (CENTER),
        .DEADZONE (DEADZONE),
        .OUT_MAX  (OUT_MAX)
    ) u_map_y (
        .clk (clk),
        .raw (y_reg),
        .out (hiz_y)
    );

    // -------------------------------------------------------------------------
    // 5) Bekçi (watchdog)
    //    Her cmd_valid'de sayaç sıfırlanır, baglanti_var = 1.
    //    TIMEOUT_CLK boyunca satır gelmezse baglanti_var = 0.
    // -------------------------------------------------------------------------
    reg [31:0] bekci_sayac;

    always @(posedge clk) begin
        if (rst) begin
            bekci_sayac  <= 32'd0;
            baglanti_var <= 1'b0;
        end else if (cmd_valid) begin
            bekci_sayac  <= 32'd0;
            baglanti_var <= 1'b1;
        end else if (bekci_sayac >= TIMEOUT_CLK - 1) begin
            baglanti_var <= 1'b0;          // sayaç burada durur
        end else begin
            bekci_sayac  <= bekci_sayac + 32'd1;
        end
    end

    // -------------------------------------------------------------------------
    // 6) Çıkışlar: bağlantı yoksa araç son komutu TUTMAZ, durur.
    // -------------------------------------------------------------------------
    always @(posedge clk) begin
        if (rst || !baglanti_var) begin
            bt_gaz        <= 16'sd0;
            bt_direksiyon <= 16'sd0;
        end else begin
            bt_gaz        <= hiz_y;
            bt_direksiyon <= hiz_x;
        end
    end

endmodule
