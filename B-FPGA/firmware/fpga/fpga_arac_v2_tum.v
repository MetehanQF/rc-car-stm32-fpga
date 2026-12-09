// =============================================================================
// fpga_arac_v2_tum.v — FPGA uzaktan kontrollü araç, TÜM MODÜLLER TEK DOSYADA (RTL v2.1)
// EEE401 HDL Proje, Grup #2 — KUANTEK TriPi (Efinix Trion T20Q144)
//
// Üst modül: top
// Sıra:
//   1) top            (Kişi 1)  birleştirme, açılış reset'i, PWM sayacı, hız kademesi
//   2) surus_secici   (Kişi 1)  komut kaynağı seçimi
//   3) diff_mixer     (Kişi 1)  sol = gaz + dir, sağ = gaz - dir, sınır
//   4) motor_pwm      (Kişi 1)  BTS7960 PWM + 2 ms ölü zaman
//   5) buton_giris    (Kişi 2)  6 buton, titreşim temizleme, korna, hız kademesi
//   6) debounce       (Kişi 2)
//   7) kumanda_alici  (Kişi 3)  ESP32 UART → gaz/direksiyon, 300 ms bekçi
//   8) uart_rx        (Kişi 3)  115200 8N1
//   9) cmd_parser     (Kişi 3)  "x,y\n" çözücü
//  10) joystick_map   (Kişi 3)  0..4095 → ±2500, ölü bölge
//  11) lamba_kontrol  (Kişi 4)  sinyal, fren, geri vites, far, kart LED'leri
//
// Pinler ve Efinity projesi: C:\Efinity\2024.1\project\fpga_arac\v2
// Bu dosya rtl/ klasöründeki dosyaların birleşimidir; Efinity projesi
// rtl/ altındaki ayrı dosyaları kullanır.
// v2.1 değişiklikleri: CHANGELOG.md (B1–B5). v2.0 hâli: arsiv/v2.0/fpga_arac_v2_tum.v
// =============================================================================


// #############################################################################
// ## top.v
// #############################################################################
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

// #############################################################################
// ## surus_secici.v
// #############################################################################
`timescale 1ns/1ps
// =============================================================================
// surus_secici.v  -  Komut kaynagini secer, iki motorun hizini hesaplar
// -----------------------------------------------------------------------------
// Oncelik:
//   buton_basili = 1            -> mod = 1 (butonlar)
//   degilse baglanti_var = 1    -> mod = 2 (Bluetooth)
//   ikisi de yoksa              -> mod = 0, iki hiz da 0
//
// Buton modu:
//   gaz        = ileri ? +BUTON_HIZ   : geri ? -BUTON_HIZ   : 0
//   direksiyon = sag   ? +BUTON_DONUS : sol  ? -BUTON_DONUS : 0
// Bluetooth modu:
//   gaz = bt_gaz, direksiyon = bt_direksiyon
//
// Karistirma diff_mixer ile: sol = gaz + dir, sag = gaz - dir, +-HIZ_SINIR.
// Cikislar kayitlidir (1 saat gecikme).
// =============================================================================
module surus_secici #(
    parameter HIZ_SINIR   = 750,   // %30 (PWM periyodu 2500)
    parameter BUTON_HIZ   = 750,
    parameter BUTON_DONUS = 500
)(
    input  wire               clk,
    input  wire               rst,
    // butonlar (debounce edilmis, aktif-yuksek)
    input  wire               ileri,
    input  wire               geri,
    input  wire               sol,
    input  wire               sag,
    input  wire               buton_basili,
    // Bluetooth
    input  wire signed [15:0] bt_gaz,
    input  wire signed [15:0] bt_direksiyon,
    input  wire               baglanti_var,
    // cikislar
    output reg  signed [15:0] sol_hiz,
    output reg  signed [15:0] sag_hiz,
    output reg         [1:0]  mod
);
    localparam [1:0] MOD_YOK = 2'd0, MOD_BUTON = 2'd1, MOD_BT = 2'd2;

    localparam signed [15:0] B_HIZ   = BUTON_HIZ;
    localparam signed [15:0] B_DONUS = BUTON_DONUS;

    reg        [1:0]  mod_c;
    reg signed [15:0] gaz, direksiyon;

    always @* begin
        if (buton_basili) begin
            mod_c      = MOD_BUTON;
            gaz        = ileri ? B_HIZ   : (geri ? -B_HIZ   : 16'sd0);
            direksiyon = sag   ? B_DONUS : (sol  ? -B_DONUS : 16'sd0);
        end else if (baglanti_var) begin
            mod_c      = MOD_BT;
            gaz        = bt_gaz;
            direksiyon = bt_direksiyon;
        end else begin
            mod_c      = MOD_YOK;
            gaz        = 16'sd0;
            direksiyon = 16'sd0;
        end
    end

    wire signed [15:0] sol_c, sag_c;

    diff_mixer #(.HIZ_SINIR(HIZ_SINIR)) u_mixer (
        .gaz        (gaz),
        .direksiyon (direksiyon),
        .sol_hiz    (sol_c),
        .sag_hiz    (sag_c)
    );

    always @(posedge clk) begin
        if (rst) begin
            sol_hiz <= 16'sd0;
            sag_hiz <= 16'sd0;
            mod     <= MOD_YOK;
        end else begin
            sol_hiz <= sol_c;
            sag_hiz <= sag_c;
            mod     <= mod_c;
        end
    end
endmodule

// #############################################################################
// ## diff_mixer.v
// #############################################################################
`timescale 1ns/1ps
// =============================================================================
// diff_mixer.v  -  Diferansiyel surus karistiricisi
//   sol_hiz = gaz + direksiyon
//   sag_hiz = gaz - direksiyon
//   sonuc +-HIZ_SINIR ile sinirlanir (kombinasyonel)
// =============================================================================
module diff_mixer #(
    parameter HIZ_SINIR = 750
)(
    input  wire signed [15:0] gaz,
    input  wire signed [15:0] direksiyon,
    output wire signed [15:0] sol_hiz,
    output wire signed [15:0] sag_hiz
);
    localparam signed [16:0] UST =  HIZ_SINIR;
    localparam signed [16:0] ALT = -HIZ_SINIR;

    // 17 bit: toplama tasmaz
    wire signed [16:0] sol_ham = {gaz[15], gaz} + {direksiyon[15], direksiyon};
    wire signed [16:0] sag_ham = {gaz[15], gaz} - {direksiyon[15], direksiyon};

    function signed [15:0] sinirla(input signed [16:0] x);
        begin
            if (x > UST)      sinirla = UST[15:0];
            else if (x < ALT) sinirla = ALT[15:0];
            else              sinirla = x[15:0];
        end
    endfunction

    assign sol_hiz = sinirla(sol_ham);
    assign sag_hiz = sinirla(sag_ham);
endmodule

// #############################################################################
// ## motor_pwm.v
// #############################################################################
`timescale 1ns/1ps
// =============================================================================
// motor_pwm.v  -  Bir BTS7960 (IBT-2) surucusu icin PWM uretici
// -----------------------------------------------------------------------------
// * RPWM ve LPWM TEK bir yon register'indan (yon) uretilir -> ikisi asla
//   ayni anda 1 olamaz.
// * Yon degisirken once yon = DUR yapilir; en az OLU_ZAMAN saat cevrimi
//   (2 ms @ 50 MHz) iki cikis da 0 kalir, sonra yeni yone gecilir.
// * Duty, ortak PWM sayacinin 0 oldugu anda guncellenir (periyot ortasinda
//   glitch olmaz).
// * DUR'dan yeni yone gecis periyodun son saatinde yapilir (sayac = PERIYOT-1);
//   ilk darbe periyot basinda baslar, periyot ortasinda kisa darbe olusmaz (v2.1).
//   Durma ve ters yon istegi ise beklemeden hemen uygulanir (guvenlik).
//
// hiz : signed 16 bit. + ileri, - geri, 0 dur. |hiz| = PERIYOT -> %100 duty.
// =============================================================================
module motor_pwm #(
    parameter PERIYOT   = 2500,     // 50 MHz / 2500 = 20 kHz PWM
    parameter OLU_ZAMAN = 100_000   // 2 ms @ 50 MHz
)(
    input  wire               clk,
    input  wire               rst,
    input  wire signed [15:0] hiz,
    input  wire        [11:0] sayac,   // top.v'deki ortak PWM sayaci (0..PERIYOT-1)
    output reg                rpwm,    // ileri
    output reg                lpwm     // geri
);
    localparam [1:0] DUR = 2'd0, ILERI = 2'd1, GERI = 2'd2;

    // Istenen yon ve mutlak hiz
    wire [1:0]  hedef_yon  = (hiz > 0) ? ILERI : (hiz < 0) ? GERI : DUR;
    wire [15:0] mutlak     = hiz[15] ? (~hiz + 16'd1) : hiz;
    wire [15:0] hedef_duty = (mutlak > PERIYOT) ? PERIYOT[15:0] : mutlak;

    reg [1:0]  yon;     // tek yon register'i
    reg [23:0] bekle;   // DUR durumunda gecen sure
    reg [15:0] duty;

    always @(posedge clk) begin
        if (rst) begin
            yon   <= DUR;
            bekle <= 24'd0;
            duty  <= 16'd0;
            rpwm  <= 1'b0;
            lpwm  <= 1'b0;
        end else begin
            // duty sadece periyot basinda degisir
            if (sayac == 12'd0)
                duty <= hedef_duty;

            // yon kontrolu + olu zaman
            if (yon != DUR) begin
                if (hedef_yon != yon) begin   // dur ya da ters yon istendi
                    yon   <= DUR;
                    bekle <= 24'd0;
                end
            end else begin
                if (bekle < OLU_ZAMAN)
                    bekle <= bekle + 24'd1;
                else if (hedef_yon != DUR && sayac == PERIYOT - 1)
                    yon <= hedef_yon;         // en az 2 ms durduk, periyot sinirinda yeni yone gec
            end

            // cikislar (kayitli, tek yon register'indan)
            rpwm <= (yon == ILERI) && (sayac < duty);
            lpwm <= (yon == GERI)  && (sayac < duty);
        end
    end
endmodule

// #############################################################################
// ## buton_giris.v
// #############################################################################
module buton_giris #(
    parameter CLK_HZ      = 50000000,
    parameter DEBOUNCE_MS = 20
)(
    input wire clk,
    input wire rst,
    // Butonlar (active-low: basinca 0)
    input wire btn_ileri_n,
    input wire btn_geri_n,
    input wire btn_sol_n,
    input wire btn_sag_n,
    input wire btn_ek1_n,   // EK1 = korna
    input wire btn_ek2_n,   // EK2 = hiz
    // Yon cikislari (basili = 1)
    output wire ileri,
    output wire geri,
    output wire sol,
    output wire sag,
    // Dort yonden herhangi biri basiliysa 1
    output wire buton_basili,
    // Korna
    output wire korna,      // aktif buzzer icin: basili tuttukca 1
    output wire korna_ses,  // pasif buzzer icin: basili tuttukca 2 kHz kare dalga
    // Hiz kademesi: 0, 1, 2, 3
    output reg [1:0] hiz
);
    wire ileri_basili;
    wire geri_basili;
    wire sol_basili;
    wire sag_basili;
    wire hiz_basili;

    // Her buton icin titresim temizleme
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d1 (.clk(clk), .rst(rst), .btn_n(btn_ileri_n), .basildi(ileri_basili));
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d2 (.clk(clk), .rst(rst), .btn_n(btn_geri_n),  .basildi(geri_basili));
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d3 (.clk(clk), .rst(rst), .btn_n(btn_sol_n),   .basildi(sol_basili));
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d4 (.clk(clk), .rst(rst), .btn_n(btn_sag_n),   .basildi(sag_basili));
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d5 (.clk(clk), .rst(rst), .btn_n(btn_ek1_n),   .basildi(korna));
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d6 (.clk(clk), .rst(rst), .btn_n(btn_ek2_n),   .basildi(hiz_basili));

    // Ileri ve geri ayni anda basiliysa ikisi de 0
    assign ileri = ileri_basili & ~geri_basili;
    assign geri  = geri_basili  & ~ileri_basili;

    // Sol ve sag ayni anda basiliysa ikisi de 0
    assign sol = sol_basili & ~sag_basili;
    assign sag = sag_basili & ~sol_basili;

    // Dort yon butonundan biri fiziksel olarak basiliysa buton_basili = 1.
    // Celisen cift (ileri+geri, sol+sag) yon cikislarini 0 yapar ama buton_basili
    // 1 kalir: surus_secici buton modunda kalir, arac durur ve telefon kontrolu
    // devralamaz (v2.1; v2.0'da celiskide buton_basili 0 oluyordu).
    assign buton_basili = ileri_basili | geri_basili | sol_basili | sag_basili;

    // Hiz: her basista 1 artar, 3'ten sonra 0'a doner
    reg hiz_onceki;
    always @(posedge clk) begin
        if (rst) begin
            hiz_onceki <= 0;
            hiz <= 0;
        end
        else begin
            hiz_onceki <= hiz_basili;
            if (hiz_basili & ~hiz_onceki) begin   // az once basilmadi, simdi basildi
                hiz <= hiz + 1;                   // 2 bit: 3 + 1 = 0
            end
        end
    end

    // Pasif buzzer icin 2 kHz ses (CLK_HZ / 4000 vurusta bir ters cevir)
    reg [31:0] ses_counter;
    reg ses;
    always @(posedge clk) begin
        if (rst) begin
            ses_counter <= 0;
            ses <= 0;
        end
        else begin
            if (ses_counter == (CLK_HZ / 4000) - 1) begin
                ses_counter <= 0;
                ses <= ~ses;
            end
            else begin
                ses_counter <= ses_counter + 1;
            end
        end
    end
    assign korna_ses = korna & ses;
endmodule

module debounce #(
    parameter CLK_HZ      = 50000000,
    parameter DEBOUNCE_MS = 20
)(
    input wire clk,
    input wire rst,
    // Ham buton (active-low: basinca 0)
    input wire btn_n,
    // Temiz cikis (basili = 1)
    output wire basildi
);
    // Baslangic degerleri = reset degerleri: konfigurasyondan sonraki ilk saatte
    // (POR henuz etkimeden) cikis "basili" gorunmesin (v2.1)
    reg s1 = 1'b1;
    reg s2 = 1'b1;
    reg kararli = 1'b1;
    reg [31:0] counter = 32'd0;

    // Iki flip-flop: butonu saate uyduruyoruz
    always @(posedge clk) begin
        if (rst) begin
            s1 <= 1;
            s2 <= 1;
        end
        else begin
            s1 <= btn_n;
            s2 <= s1;
        end
    end

    // Buton DEBOUNCE_MS (20 ms) boyunca ayni kalirsa kabul et
    always @(posedge clk) begin
        if (rst) begin
            counter <= 0;
            kararli <= 1;
        end
        else begin
            if (s2 == kararli) begin
                counter <= 0;
            end
            else begin
                if (counter == (CLK_HZ / 1000) * DEBOUNCE_MS - 1) begin
                    counter <= 0;
                    kararli <= s2;
                end
                else begin
                    counter <= counter + 1;
                end
            end
        end
    end

    // Ters cevir: basili = 1
    assign basildi = ~kararli;
endmodule

// #############################################################################
// ## kumanda_alici.v
// #############################################################################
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

// #############################################################################
// ## uart_rx.v
// #############################################################################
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

// #############################################################################
// ## cmd_parser.v
// #############################################################################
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

// #############################################################################
// ## joystick_map.v
// #############################################################################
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

// #############################################################################
// ## lamba_kontrol.v
// #############################################################################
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
