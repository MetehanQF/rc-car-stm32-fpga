// =============================================================================
// lamba_kontrol.v  —  Kişi 4: araç lambaları ve kart durum LED'leri
// EEE401 HDL Proje, Grup #2 — Uzaktan kontrollü araç
//
// Sadece okur, aracı kontrol etmez. Girişler Kişi 1'in surus_secici'sinden
// (sol_hiz, sag_hiz, mod) ve Kişi 3'ün kumanda_alici'sinden (baglanti_var).
//
//   LED1  her zaman 1 Hz yanıp söner (sistem çalışıyor)
//   LED2  baglanti_var = 1 ise sürekli, 0 ise 4 Hz yanıp söner
//   LED3  mod == 2 (telefon/Bluetooth ile sürülüyor)
//   LED4  araç hareket ediyor (sol_hiz != 0 ya da sag_hiz != 0)
//   Sol sinyal  sol_hiz < sag_hiz - DONUS_ESIK  -> 1,5 Hz
//   Sağ sinyal  sag_hiz < sol_hiz - DONUS_ESIK  -> 1,5 Hz
//   Dörtlüler   mod == 0 -> iki sinyal birlikte 1,5 Hz
//   Fren        iki hız da 0, ya da ortalama hızın büyüklüğü azaldı
//               (azalmadan sonra en az FREN_TUT_MS yanık kalır)
//   Geri vites  sol_hiz < 0 ve sag_hiz < 0
//   Far         mod != 0
//
// Bütün yanıp sönmeler aynı 1 ms tikinden türetilir; iki sinyal aynı
// sayaçla yanıp söndüğü için hep birlikte yanar.
//
// Kurallar: tek saat (clk), senkron aktif-yüksek rst, Verilog-2001, latch yok.
// Süreler CLK_HZ'den hesaplanır; simülasyonda küçük CLK_HZ verilebilir.
// =============================================================================
module lamba_kontrol #(
    parameter integer CLK_HZ      = 50_000_000,
    parameter integer DONUS_ESIK  = 200,
    parameter integer FREN_TUT_MS = 500
)(
    input  wire               clk,
    input  wire               rst,             // aktif-yüksek, senkron
    input  wire signed [15:0] sol_hiz,         // + ileri
    input  wire signed [15:0] sag_hiz,
    input  wire               baglanti_var,
    input  wire        [1:0]  mod,             // 0 dur, 1 butonlar, 2 kumanda
    output reg         [3:0]  led,             // kart LED1..LED4, active-high
    output reg                lamba_sol_sinyal,
    output reg                lamba_sag_sinyal,
    output reg                lamba_fren,
    output reg                lamba_geri,
    output reg                lamba_far
);

    // -------------------------------------------------------------------------
    // 1) 1 ms tik
    // -------------------------------------------------------------------------
    localparam integer MS_TIK = (CLK_HZ >= 1000) ? CLK_HZ / 1000 : 1;

    reg  [31:0] tik_sayac;
    wire        ms = (tik_sayac == MS_TIK - 1);

    always @(posedge clk) begin
        if (rst || ms)
            tik_sayac <= 32'd0;
        else
            tik_sayac <= tik_sayac + 32'd1;
    end

    // -------------------------------------------------------------------------
    // 2) Yanıp sönmeler (yarım periyot: 1 Hz 500 ms, 4 Hz 125 ms, 1,5 Hz 333 ms)
    // -------------------------------------------------------------------------
    reg [8:0] s_1hz, s_4hz, s_15hz;
    reg       y_1hz, y_4hz, y_15hz;

    always @(posedge clk) begin
        if (rst) begin
            s_1hz  <= 9'd0;  y_1hz  <= 1'b0;
            s_4hz  <= 9'd0;  y_4hz  <= 1'b0;
            s_15hz <= 9'd0;  y_15hz <= 1'b0;
        end else if (ms) begin
            if (s_1hz == 9'd499) begin s_1hz <= 9'd0; y_1hz <= ~y_1hz; end
            else                        s_1hz <= s_1hz + 9'd1;

            if (s_4hz == 9'd124) begin s_4hz <= 9'd0; y_4hz <= ~y_4hz; end
            else                        s_4hz <= s_4hz + 9'd1;

            if (s_15hz == 9'd332) begin s_15hz <= 9'd0; y_15hz <= ~y_15hz; end
            else                         s_15hz <= s_15hz + 9'd1;
        end
    end

    // -------------------------------------------------------------------------
    // 3) Hareket, dönüş, geri
    // -------------------------------------------------------------------------
    wire signed [16:0] sol_g = sol_hiz;        // 17 bit: çıkarmada taşma olmasın
    wire signed [16:0] sag_g = sag_hiz;

    wire duruyor = (sol_hiz == 16'sd0) && (sag_hiz == 16'sd0);
    wire sola    = (sol_g < sag_g - DONUS_ESIK);
    wire saga    = (sag_g < sol_g - DONUS_ESIK);
    wire geri    = (sol_hiz < 16'sd0) && (sag_hiz < 16'sd0);

    // -------------------------------------------------------------------------
    // 4) Fren: ortalama hızın büyüklüğü azalınca FREN_TUT_MS yanık kalır.
    //    |sol + sag| ile karşılaştırmak |ortalama| ile karşılaştırmakla aynı.
    // -------------------------------------------------------------------------
    wire signed [16:0] toplam   = sol_g + sag_g;
    wire        [16:0] buyukluk = toplam[16] ? -toplam : toplam;

    reg [16:0] onceki_buyukluk;
    reg [15:0] fren_kalan_ms;

    always @(posedge clk) begin
        if (rst) begin
            onceki_buyukluk <= 17'd0;
            fren_kalan_ms   <= 16'd0;
        end else begin
            onceki_buyukluk <= buyukluk;
            if (buyukluk < onceki_buyukluk)
                fren_kalan_ms <= FREN_TUT_MS;
            else if (ms && fren_kalan_ms != 16'd0)
                fren_kalan_ms <= fren_kalan_ms - 16'd1;
        end
    end

    // -------------------------------------------------------------------------
    // 5) Çıkışlar (kayıtlı)
    // -------------------------------------------------------------------------
    always @(posedge clk) begin
        if (rst) begin
            led              <= 4'd0;
            lamba_sol_sinyal <= 1'b0;
            lamba_sag_sinyal <= 1'b0;
            lamba_fren       <= 1'b0;
            lamba_geri       <= 1'b0;
            lamba_far        <= 1'b0;
        end else begin
            led[0]           <= y_1hz;
            led[1]           <= baglanti_var | y_4hz;
            led[2]           <= (mod == 2'd2);
            led[3]           <= !duruyor;
            lamba_sol_sinyal <= (sola || mod == 2'd0) && y_15hz;
            lamba_sag_sinyal <= (saga || mod == 2'd0) && y_15hz;
            lamba_fren       <= duruyor || (fren_kalan_ms != 16'd0);
            lamba_geri       <= geri;
            lamba_far        <= (mod != 2'd0);
        end
    end

endmodule
