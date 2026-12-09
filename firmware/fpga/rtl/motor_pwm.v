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
