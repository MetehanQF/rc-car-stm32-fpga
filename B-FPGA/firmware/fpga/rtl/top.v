`timescale 1ns/1ps
// =============================================================================
// top.v  -  FPGA Arac ust modul (Kisi 1: motor surucu + birlestirme)
// -----------------------------------------------------------------------------
// Pinler (Efinity Interface Designer'da atanir, v2.peri.xml):
//   clk_50      : PLL_BR0 cikisi, 50 MHz  (kaynak GPIOR_157_PLLIN, bacak 75)
//   sol_rpwm    : PMOD-1 P1_0  GPIOB_RXN10   sol motor ileri
//   sol_lpwm    : PMOD-1 P1_1  GPIOB_RXP07   sol motor geri
//   sag_rpwm    : PMOD-1 P1_2  GPIOB_RXP03   sag motor ileri
//   sag_lpwm    : PMOD-1 P1_3  GPIOB_RXN02   sag motor geri
//   btn_ileri_n : 40 pin konn. pin 11 (R84)  - Kisi 2
//   btn_geri_n  : 40 pin konn. pin 12 (R86)  - Kisi 2
//   btn_sol_n   : 40 pin konn. pin 13 (R85)  - Kisi 2
//   btn_sag_n   : 40 pin konn. pin 16 (R87)  - Kisi 2
//   btn_ek1_n   : 40 pin konn. pin 15 (R112) - Kisi 2 (korna)
//   btn_ek2_n   : 40 pin konn. pin 18 (R113) - Kisi 2 (hiz kademesi)
//   (butonlarin ortak ucu pin 14 GND; girislerde weak pull-up acik)
//   uart_rx     : 40 pin konn. pin 33 (R135) - Kisi 3, ESP32 GPIO17 (330 ohm)
//   lamba_*     : PMOD-2 P2_0..P2_4          - Kisi 4
//   led[3:0]    : kart LED1..LED4            - Kisi 4 durum paneli
//   buzzer      : 40 pin konn. pin 35 (R138) - korna (NPN tabanina 1k)
//
// Motor surucu GND'leri PMOD-1 GND'ye, ESP32 GND'si pin 34'e baglanir.
// =============================================================================
module top #(
    // Simulasyonda kucuk CLK_HZ / POR_BIT verilir; kart icin varsayilanlar.
    parameter CLK_HZ      = 50_000_000,
    parameter POR_BIT     = 20,          // acilis reset'i 2^POR_BIT cevrim
    // Tam hiz degerleri; EK2 hiz kademesi bunlari %30/%50/%75/%100 olcekler.
    // Acilista kademe 0 (%30): butonla 750 ileri, 510 donus.
    parameter HIZ_SINIR   = 2500,
    parameter BUTON_HIZ   = 2500,
    parameter BUTON_DONUS = 1700
)(
    input  wire clk_50,

    input  wire btn_ileri_n,
    input  wire btn_geri_n,
    input  wire btn_sol_n,
    input  wire btn_sag_n,
    input  wire btn_ek1_n,
    input  wire btn_ek2_n,

    input  wire uart_rx,

    output wire sol_rpwm,
    output wire sol_lpwm,
    output wire sag_rpwm,
    output wire sag_lpwm,

    output wire lamba_sol_sinyal,
    output wire lamba_sag_sinyal,
    output wire lamba_fren,
    output wire lamba_geri,
    output wire lamba_far,
    output wire [3:0] led,
    output wire buzzer
);
    // ---------------- Parametreler ----------------
    localparam PWM_PERIYOT = 2500;          // 50 MHz'de 20 kHz
    localparam OLU_ZAMAN   = CLK_HZ / 500;  // 2 ms

    // ---------------- Acilis reset'i ----------------
    // Konfigurasyondan sonra ~21 ms reset (2^20 cevrim).
    reg [POR_BIT:0] por_say = 0;
    wire rst = ~por_say[POR_BIT];
    always @(posedge clk_50)
        if (!por_say[POR_BIT])
            por_say <= por_say + 1'b1;

    // ---------------- Ortak PWM sayaci ----------------
    reg [11:0] pwm_sayac;
    always @(posedge clk_50) begin
        if (rst || pwm_sayac == PWM_PERIYOT - 1)
            pwm_sayac <= 12'd0;
        else
            pwm_sayac <= pwm_sayac + 12'd1;
    end

    // ---------------- Butonlar (Kisi 2) ----------------
    // EK1 = korna, EK2 = hiz kademesi (her basista 0 -> 1 -> 2 -> 3 -> 0)
    wire ileri, geri, sol, sag, buton_basili;
    wire korna, korna_ses;
    wire [1:0] hiz_kademe;

    buton_giris #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(20)) u_buton (
        .clk          (clk_50),
        .rst          (rst),
        .btn_ileri_n  (btn_ileri_n),
        .btn_geri_n   (btn_geri_n),
        .btn_sol_n    (btn_sol_n),
        .btn_sag_n    (btn_sag_n),
        .btn_ek1_n    (btn_ek1_n),
        .btn_ek2_n    (btn_ek2_n),
        .ileri        (ileri),
        .geri         (geri),
        .sol          (sol),
        .sag          (sag),
        .buton_basili (buton_basili),
        .korna        (korna),
        .korna_ses    (korna_ses),
        .hiz          (hiz_kademe)
    );

    // Aktif buzzer (NPN ile surulur): basili tuttukca 1
    assign buzzer = korna;

    // ---------------- Telefon / ESP32 (Kisi 3) ----------------
    wire signed [15:0] bt_gaz, bt_direksiyon;
    wire               baglanti_var;

    kumanda_alici #(
        .CLK_HZ     (CLK_HZ),
        .BAUD       (115_200),
        .TIMEOUT_MS (300),
        .CENTER     (2048),
        .DEADZONE   (200),
        .OUT_MAX    (2500),
        .INVERT_X   (0),
        .INVERT_Y   (0)
    ) u_kumanda (
        .clk           (clk_50),
        .rst           (rst),
        .uart_rx       (uart_rx),
        .bt_gaz        (bt_gaz),
        .bt_direksiyon (bt_direksiyon),
        .baglanti_var  (baglanti_var)
    );

    // ---------------- Surus secici ----------------
    wire signed [15:0] sol_hiz, sag_hiz;
    wire        [1:0]  mod;

    surus_secici #(
        .HIZ_SINIR   (HIZ_SINIR),
        .BUTON_HIZ   (BUTON_HIZ),
        .BUTON_DONUS (BUTON_DONUS)
    ) u_secici (
        .clk           (clk_50),
        .rst           (rst),
        .ileri         (ileri),
        .geri          (geri),
        .sol           (sol),
        .sag           (sag),
        .buton_basili  (buton_basili),
        .bt_gaz        (bt_gaz),
        .bt_direksiyon (bt_direksiyon),
        .baglanti_var  (baglanti_var),
        .sol_hiz       (sol_hiz),
        .sag_hiz       (sag_hiz),
        .mod           (mod)
    );

    // ---------------- Hiz kademesi (EK2) ----------------
    // Iki teker ayni oranla olceklenir, donus orani bozulmaz.
    // carpan / 256: 77 = %30, 128 = %50, 192 = %75, 256 = %100
    reg [8:0] kademe_carpan;
    always @* begin
        case (hiz_kademe)
            2'd0:    kademe_carpan = 9'd77;
            2'd1:    kademe_carpan = 9'd128;
            2'd2:    kademe_carpan = 9'd192;
            default: kademe_carpan = 9'd256;
        endcase
    end

    wire signed [25:0] sol_carpim = sol_hiz * $signed({1'b0, kademe_carpan});
    wire signed [25:0] sag_carpim = sag_hiz * $signed({1'b0, kademe_carpan});

    reg signed [15:0] sol_motor, sag_motor;   // motorlara giden gercek hiz
    always @(posedge clk_50) begin
        if (rst) begin
            sol_motor <= 16'sd0;
            sag_motor <= 16'sd0;
        end else begin
            sol_motor <= sol_carpim[23:8];    // / 256; sonuc en fazla +-2500
            sag_motor <= sag_carpim[23:8];
        end
    end

    // ---------------- Motorlar ----------------
    motor_pwm #(.PERIYOT(PWM_PERIYOT), .OLU_ZAMAN(OLU_ZAMAN)) u_sol_motor (
        .clk   (clk_50),
        .rst   (rst),
        .hiz   (sol_motor),
        .sayac (pwm_sayac),
        .rpwm  (sol_rpwm),
        .lpwm  (sol_lpwm)
    );

    motor_pwm #(.PERIYOT(PWM_PERIYOT), .OLU_ZAMAN(OLU_ZAMAN)) u_sag_motor (
        .clk   (clk_50),
        .rst   (rst),
        .hiz   (sag_motor),
        .sayac (pwm_sayac),
        .rpwm  (sag_rpwm),
        .lpwm  (sag_lpwm)
    );

    // ---------------- Lambalar (Kisi 4) ----------------
    lamba_kontrol #(
        .CLK_HZ      (CLK_HZ),
        .DONUS_ESIK  (200),
        .FREN_TUT_MS (500)
    ) u_lamba (
        .clk              (clk_50),
        .rst              (rst),
        .sol_hiz          (sol_motor),
        .sag_hiz          (sag_motor),
        .baglanti_var     (baglanti_var),
        .mod              (mod),
        .led              (led),
        .lamba_sol_sinyal (lamba_sol_sinyal),
        .lamba_sag_sinyal (lamba_sag_sinyal),
        .lamba_fren       (lamba_fren),
        .lamba_geri       (lamba_geri),
        .lamba_far        (lamba_far)
    );

endmodule
