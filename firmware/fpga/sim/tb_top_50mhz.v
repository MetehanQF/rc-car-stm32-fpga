// =============================================================================
// tb_top_50mhz.v — GERÇEK PARAMETRELERLE tüm sistem testi.
//
// top, kartla aynı parametrelerle çalıştırılır: CLK_HZ = 50 MHz, POR_BIT = 20
// (açılış reset'i 2^20 saat = 20,97 ms), UART 115200 baud (434 saat/bit),
// 20 ms debounce = 1 000 000 saat, 300 ms bekçi = 15 000 000 saat, PWM 2500 saat
// = 20 kHz, ölü zaman 100 000 saat = 2 ms. Simülasyon yaklaşık 3,2 s (160 milyon
// saat) sürer. Zamanlar saat çevrimi kesinliğinde ölçülür; ölçüm araç simülasyondur,
// osiloskop değildir.
//
// Zaman çizelgesi (ms):
//   0      İLERİ basılı (açılışta basılı buton)        80  İLERİ bırakılır
//   130    EK1 19,99 ms (999 999 saat)                 170 EK1 30 ms
//   230..380  EK2 üç kez -> kademe 3                   100..1100 kaynak yok: dörtlüler, LED2 4 Hz
//   1100.. telefon satırları (her 100 ms)              1400..1500 telefon + İLERİ + GERİ
//   1950   yavaşlama satırı (fren tutma)               2550, 2650 geri, verici %2,1 hızlı
//   2750, 2850 ileri, verici %2,1 yavaş (son satır)    ~3150 bekçi: motorlar durur
// =============================================================================
`timescale 1ns/1ps

module tb_top_50mhz
`ifdef CXXRTL
    (input wire clk, output reg bitti);
`else
    ;
    reg clk = 1'b0;
    reg bitti;
    always #10 clk = ~clk;
`endif

    localparam CLK_HZ = 50_000_000;
    localparam MS     = 50_000;
    localparam POR    = 1 << 20;               // 1 048 576 saat
    localparam N_DB   = 1_000_000;             // 20 ms
    localparam T_BK   = 15_000_000;            // 300 ms
    localparam OLU    = 100_000;               // 2 ms
    localparam PER    = 2500;
    localparam BITIS  = 3_200 * MS;

    // ---------------- Butonlar (1 = basılı) ----------------
    reg b_il = 1, b_ge = 0, b_so = 0, b_sa = 0, b_e1 = 0, b_e2 = 0;

    // ---------------- ESP32 yerine üç UART verici ----------------
    // v0: 434 saat/bit (115 207 baud), v1: 425 (%2,1 hızlı), v2: 443 (%2,1 yavaş)
    reg            bas0 = 0, bas1 = 0, bas2 = 0;
    reg [8*16-1:0] satir = 0;
    wire           tx0, tx1, tx2, m0, m1, m2;
    tb_uart_verici #(.BIT(434)) v0 (.clk(clk), .basla(bas0), .satir(satir), .bozuk_no(5'd0), .tx(tx0), .mesgul(m0));
    tb_uart_verici #(.BIT(425)) v1 (.clk(clk), .basla(bas1), .satir(satir), .bozuk_no(5'd0), .tx(tx1), .mesgul(m1));
    tb_uart_verici #(.BIT(443)) v2 (.clk(clk), .basla(bas2), .satir(satir), .bozuk_no(5'd0), .tx(tx2), .mesgul(m2));
    wire uart = tx0 & tx1 & tx2;               // boşta hepsi 1

    // ---------------- Test edilen tasarım (kart parametreleri) ----------------
    wire sol_r, sol_l, sag_r, sag_l;
    wire l_sol, l_sag, l_fren, l_geri, l_far, buzzer;
    wire [3:0] led;

    top #(.CLK_HZ(CLK_HZ), .POR_BIT(20)) dut (
        .clk_50(clk),
        .btn_ileri_n(!b_il), .btn_geri_n(!b_ge), .btn_sol_n(!b_so), .btn_sag_n(!b_sa),
        .btn_ek1_n(!b_e1), .btn_ek2_n(!b_e2),
        .uart_rx(uart),
        .sol_rpwm(sol_r), .sol_lpwm(sol_l), .sag_rpwm(sag_r), .sag_lpwm(sag_l),
        .lamba_sol_sinyal(l_sol), .lamba_sag_sinyal(l_sag), .lamba_fren(l_fren),
        .lamba_geri(l_geri), .lamba_far(l_far), .led(led), .buzzer(buzzer));

    // ---------------- Telefon satırları ----------------
    reg [4:0]  hat = 0;
    reg [31:0] h_ms;
    reg [8*16-1:0] h_satir;
    reg [1:0]  h_v;
    always @* begin
        h_v = 0; h_satir = "2048,4095\n";
        case (hat)
            5'd0:  begin h_ms = 1100; h_satir = "\n"; end
            5'd1:  h_ms = 1150;  5'd2: h_ms = 1250;  5'd3: h_ms = 1350;  5'd4: h_ms = 1450;
            5'd5:  h_ms = 1550;  5'd6: h_ms = 1650;  5'd7: h_ms = 1750;  5'd8: h_ms = 1850;
            5'd9:  begin h_ms = 1950; h_satir = "2048,3500\n"; end     // yavaşlama: fren tutma
            5'd10: begin h_ms = 2050; h_satir = "2048,3500\n"; end
            5'd11: begin h_ms = 2150; h_satir = "2048,3500\n"; end
            5'd12: begin h_ms = 2250; h_satir = "2048,3500\n"; end
            5'd13: begin h_ms = 2350; h_satir = "2048,3500\n"; end
            5'd14: begin h_ms = 2450; h_satir = "2048,3500\n"; end
            5'd15: begin h_ms = 2550; h_satir = "2048,0\n"; h_v = 1; end
            5'd16: begin h_ms = 2650; h_satir = "2048,0\n"; h_v = 1; end
            5'd17: begin h_ms = 2750; h_v = 2; end
            5'd18: begin h_ms = 2850; h_v = 2; end                       // son satır
            default: h_ms = 32'hFFFF_FFFF;
        endcase
    end

    reg [31:0] zaman = 0;
    reg        m2_d = 0;
    reg [31:0] t_son_hat = 0;                  // son satırın stop biti bittiği an

    always @(posedge clk) begin
        zaman <= zaman + 1;
        bas0 <= 0; bas1 <= 0; bas2 <= 0;
        if (h_ms != 32'hFFFF_FFFF && zaman == h_ms * MS) begin
            satir <= h_satir;
            case (h_v) 2'd1: bas1 <= 1; 2'd2: bas2 <= 1; default: bas0 <= 1; endcase
            hat <= hat + 1;
        end
        m2_d <= m2;
        if (~m2 & m2_d) t_son_hat <= zaman;
        // butonlar
        if (zaman == 80 * MS)                    b_il <= 0;
        if (zaman == 130 * MS)                   b_e1 <= 1;
        if (zaman == 130 * MS + N_DB - 1)        b_e1 <= 0;        // 999 999 saat
        if (zaman == 170 * MS)                   b_e1 <= 1;
        if (zaman == 200 * MS)                   b_e1 <= 0;
        if (zaman == 230 * MS || zaman == 290 * MS || zaman == 350 * MS) b_e2 <= 1;
        if (zaman == 260 * MS || zaman == 320 * MS || zaman == 380 * MS) b_e2 <= 0;
        if (zaman == 1400 * MS) begin b_il <= 1; b_ge <= 1; end
        if (zaman == 1500 * MS) begin b_il <= 0; b_ge <= 0; end
    end

    // ---------------- Ölçümler ----------------
    reg r0d = 0, l0d = 0, r1d = 0, l1d = 0, buz_d = 0, led0_d = 0, led1_d = 0, ls_d = 0, fren_d = 0;
    reg por_temiz = 1;
    reg [31:0] t_ilk_r = 0;  reg ilk_r_var = 0;
    // PWM periyodu / darbe genişliği (kademe 0, İLERİ butonu): ilk darbeden sonra 2 periyot atlanır, 20 periyot ölçülür
    reg [31:0] yuk0 = 0, yuk1 = 0;
    reg [15:0] per0 = 0, per1 = 0;  reg [7:0] iyi0 = 0, iyi1 = 0;
    reg [31:0] t_buz_on = 0, t_buz_off = 0;  reg buz_erken = 0;
    reg [31:0] led0_t1 = 0, led0_t2 = 0, led1_t1 = 0, led1_t2 = 0, ls_t1 = 0, ls_t2 = 0, ls_dus = 0;
    reg [7:0]  led0_n = 0, led1_n = 0, ls_n = 0;
    reg        dortlu_ayni = 1;
    reg        tel_tam = 0, celiski_temiz = 1, geri_tam = 0, ileri_tam = 0;
    reg [31:0] t_fren_on = 0, t_fren_off = 0;  reg [1:0] fren_n = 0;
    reg [31:0] t_dur = 0;  reg dur_var = 0;
    // her motor için ayrı ölü zaman ve çakışma
    reg [31:0] cak = 0, min0 = 32'hFFFF_FFFF, min1 = 32'hFFFF_FFFF, sr0 = 0, sl0 = 0, sr1 = 0, sl1 = 0;
    reg        vr0 = 0, vl0 = 0, vr1 = 0, vl1 = 0;
    reg [7:0]  yd0 = 0, yd1 = 0;
    // ortak PWM sayacının bağımsız modeli (açılış reset'i 2^20 saat)
    reg [20:0] tb_por = 0;
    reg [11:0] ref_sayac = 0;
    reg [31:0] orta = 0;

    always @(posedge clk) begin
        r0d <= sol_r; l0d <= sol_l; r1d <= sag_r; l1d <= sag_l; buz_d <= buzzer;
        led0_d <= led[0]; led1_d <= led[1]; ls_d <= l_sol; fren_d <= l_fren;

        if (!tb_por[20]) tb_por <= tb_por + 1;
        ref_sayac <= (!tb_por[20] || ref_sayac == PER - 1) ? 12'd0 : ref_sayac + 12'd1;
        if ((sol_r & ~r0d) | (sol_l & ~l0d) | (sag_r & ~r1d) | (sag_l & ~l1d))
            if (ref_sayac != 12'd1 && ref_sayac != 12'd2) orta <= orta + 1;

        // 1) açılış reset'i boyunca bütün çıkışlar 0
        if (zaman < POR && (sol_r | sol_l | sag_r | sag_l | l_sol | l_sag | l_fren | l_geri | l_far | (|led) | buzzer))
            por_temiz <= 0;
        // 2) açılışta basılı İLERİ: ilk RPWM
        if (sol_r & ~r0d & !ilk_r_var) begin ilk_r_var <= 1; t_ilk_r <= zaman; end
        // 3) PWM periyodu ve darbe genişliği (İLERİ basılıyken, 80 ms'ye kadar)
        if (zaman < 80 * MS) begin
            if (sol_r & ~r0d) begin
                if (per0 >= 2 && per0 < 22 && zaman - yuk0 == PER) iyi0 <= iyi0 + 1;
                yuk0 <= zaman; per0 <= per0 + 1;
            end
            if (~sol_r & r0d && per0 >= 3 && per0 <= 22 && zaman - yuk0 == 751) iyi0 <= iyi0 + 1;
            if (sag_r & ~r1d) begin
                if (per1 >= 2 && per1 < 22 && zaman - yuk1 == PER) iyi1 <= iyi1 + 1;
                yuk1 <= zaman; per1 <= per1 + 1;
            end
            if (~sag_r & r1d && per1 >= 3 && per1 <= 22 && zaman - yuk1 == 751) iyi1 <= iyi1 + 1;
        end
        // 4-5) EK1 korna (buzzer doğrudan debounce çıkışıdır)
        if (zaman >= 130 * MS && zaman < 165 * MS && buzzer) buz_erken <= 1;
        if (buzzer & ~buz_d) t_buz_on  <= zaman;
        if (~buzzer & buz_d) t_buz_off <= zaman;
        // 6) LED1 1 Hz
        if (led[0] & ~led0_d) begin
            led0_n <= led0_n + 1;
            if (led0_n == 0) led0_t1 <= zaman;
            if (led0_n == 1) led0_t2 <= zaman;
        end
        // 7) LED2: bağlantı yokken 4 Hz (100..1100 ms)
        if (led[1] & ~led1_d && zaman > 100 * MS && zaman < 1100 * MS) begin
            led1_n <= led1_n + 1;
            if (led1_n == 0) led1_t1 <= zaman;
            if (led1_n == 1) led1_t2 <= zaman;
        end
        // 8) dörtlüler (100..1100 ms, kaynak yok)
        if (zaman > 100 * MS && zaman < 1100 * MS) begin
            if (l_sol != l_sag) dortlu_ayni <= 0;
            if (l_sol & ~ls_d) begin
                ls_n <= ls_n + 1;
                if (ls_n == 0) ls_t1 <= zaman;
                if (ls_n == 1) ls_t2 <= zaman;
            end
            if (~l_sol & ls_d && ls_n == 1) ls_dus <= zaman;      // ilk darbenin bitişi
        end
        // 9) telefon, kademe 3: iki motor %100 (1300 ms)
        if (zaman == 1300 * MS) tel_tam <= sol_r && sag_r && led[2];
        // 10) telefon + İLERİ + GERİ (1425..1495 ms): bütün PWM 0
        if (zaman > 1425 * MS && zaman < 1495 * MS && (sol_r | sol_l | sag_r | sag_l | led[2])) celiski_temiz <= 0;
        // 11) fren tutma (1950 ms yavaşlama; önceki fren tutması 1920 ms'de biter)
        if (zaman > 1930 * MS && zaman < 2540 * MS) begin
            if (l_fren & ~fren_d) begin t_fren_on <= zaman; fren_n <= fren_n + 1; end
            if (~l_fren & fren_d) t_fren_off <= zaman;
        end
        // 12-13) hızlı / yavaş verici
        if (zaman == 2720 * MS) geri_tam  <= sol_l && sag_l && !sol_r && !sag_r && l_geri;
        if (zaman == 2920 * MS) ileri_tam <= sol_r && sag_r && !sol_l && !sag_l;
        // 14) bekçi: son satırdan sonra RPWM'in düştüğü an
        if (zaman > 2860 * MS && ~sol_r & r0d && !dur_var) begin dur_var <= 1; t_dur <= zaman; end
        // 15) her motor için ayrı çakışma ve ölü zaman
        if ((sol_r & sol_l) | (sag_r & sag_l)) cak <= cak + 1;
        if (sol_r) begin if (vl0 && (!vr0 || sl0 > sr0)) begin if (zaman - sl0 < min0) min0 <= zaman - sl0; yd0 <= yd0 + 1; end sr0 <= zaman; vr0 <= 1; end
        if (sol_l) begin if (vr0 && (!vl0 || sr0 > sl0)) begin if (zaman - sr0 < min0) min0 <= zaman - sr0; yd0 <= yd0 + 1; end sl0 <= zaman; vl0 <= 1; end
        if (sag_r) begin if (vl1 && (!vr1 || sl1 > sr1)) begin if (zaman - sl1 < min1) min1 <= zaman - sl1; yd1 <= yd1 + 1; end sr1 <= zaman; vr1 <= 1; end
        if (sag_l) begin if (vr1 && (!vl1 || sr1 > sl1)) begin if (zaman - sr1 < min1) min1 <= zaman - sr1; yd1 <= yd1 + 1; end sl1 <= zaman; vl1 <= 1; end
    end

    // ---------------- Sonuç ----------------
    reg [7:0] hata = 0, gecti = 0;
    reg ok;
    task yaz(input b);
        begin if (b) gecti = gecti + 1; else hata = hata + 1; end
    endtask

    always @(posedge clk) if (zaman == BITIS) begin
        ok = por_temiz;
        $display("%s  1. Acilis reset'i (2^20 = %0d saat = 20,97 ms) boyunca butun cikislar 0", ok ? "[GECTI]" : "[KALDI]", POR); yaz(ok);
        ok = ilk_r_var && t_ilk_r - POR >= N_DB && t_ilk_r - POR <= N_DB + PER + 10;
        $display("%s  2. Acilista basili ILERI: ilk RPWM reset bitiminden %0d saat sonra (20 ms = %0d, + periyot hizasi <= %0d)", ok ? "[GECTI]" : "[KALDI]", t_ilk_r - POR, N_DB, PER); yaz(ok);
        ok = iyi0 == 40 && iyi1 == 40;
        $display("%s  3. PWM: 20 ardisik periyot tam %0d saat (20 kHz) ve darbe tam 751 saat (%%30,04): sol %0d/40, sag %0d/40 olcum", ok ? "[GECTI]" : "[KALDI]", PER, iyi0, iyi1); yaz(ok);
        ok = !buz_erken;
        $display("%s  4. EK1 999 999 saat (20 ms - 1 saat) basildi: buzzer hic calmadi", ok ? "[GECTI]" : "[KALDI]"); yaz(ok);
        ok = t_buz_on - 170 * MS == N_DB + 3 && t_buz_off - 200 * MS == N_DB + 3;
        $display("%s  5. EK1 30 ms: buzzer basistan %0d saat sonra calip birakmadan %0d saat sonra sustu (20 ms + 3 saat)", ok ? "[GECTI]" : "[KALDI]", t_buz_on - 170 * MS, t_buz_off - 200 * MS); yaz(ok);
        ok = led0_n >= 2 && led0_t2 - led0_t1 == 50_000_000;
        $display("%s  6. LED1: iki yukselme arasi %0d saat (1 Hz = 50 000 000)", ok ? "[GECTI]" : "[KALDI]", led0_t2 - led0_t1); yaz(ok);
        ok = led1_n >= 2 && led1_t2 - led1_t1 == 12_500_000;
        $display("%s  7. LED2 baglanti yokken: periyot %0d saat (4 Hz = 12 500 000)", ok ? "[GECTI]" : "[KALDI]", led1_t2 - led1_t1); yaz(ok);
        ok = dortlu_ayni && ls_n >= 2 && ls_t2 - ls_t1 == 33_300_000 && ls_dus - ls_t1 == 16_650_000;
        $display("%s  8. Dortluler: periyot %0d saat (666 ms), yanik %0d saat (333 ms), iki sinyal her saat ayni", ok ? "[GECTI]" : "[KALDI]", ls_t2 - ls_t1, ls_dus - ls_t1); yaz(ok);
        ok = tel_tam;
        $display("%s  9. Telefon 115200 baud (434 saat/bit): satir kabul, kademe 3'te iki motor %%100, LED3", ok ? "[GECTI]" : "[KALDI]"); yaz(ok);
        ok = celiski_temiz;
        $display("%s 10. Telefon bagliyken ILERI + GERI: 1425-1495 ms boyunca dort PWM 0, LED3 sonuk", ok ? "[GECTI]" : "[KALDI]"); yaz(ok);
        ok = fren_n == 1 && t_fren_off - t_fren_on >= 24_950_000 && t_fren_off - t_fren_on <= 25_000_005;
        $display("%s 11. Yavaslamada fren %0d saat yandi (500 ms, 1 ms tik toleransi: 24 950 000 .. 25 000 000)", ok ? "[GECTI]" : "[KALDI]", t_fren_off - t_fren_on); yaz(ok);
        ok = geri_tam;
        $display("%s 12. Verici %%2,1 hizli (425 saat/bit): satir kabul, iki motor geri %%100, geri vites", ok ? "[GECTI]" : "[KALDI]"); yaz(ok);
        ok = ileri_tam;
        $display("%s 13. Verici %%2,1 yavas (443 saat/bit): satir kabul, iki motor ileri %%100", ok ? "[GECTI]" : "[KALDI]"); yaz(ok);
        ok = dur_var && t_dur - t_son_hat + 443 >= T_BK && t_dur - t_son_hat <= T_BK + 10;
        $display("%s 14. Bekci: son satirin bitisinden RPWM dususune %0d saat (300 ms = %0d, 1 bit toleransla)", ok ? "[GECTI]" : "[KALDI]", t_dur - t_son_hat, T_BK); yaz(ok);
        ok = cak == 0 && min0 >= OLU && min1 >= OLU && yd0 >= 2 && yd1 >= 2;
        $display("%s 15. Cakisma %0d; en kisa ters yon boslugu sol %0d, sag %0d saat (>= %0d = 2 ms), %0d/%0d yon degisimi", ok ? "[GECTI]" : "[KALDI]", cak, min0, min1, OLU, yd0, yd1); yaz(ok);
        ok = orta == 0;
        $display("%s 16. Butun darbeler ortak PWM periyodunun basinda basladi (%0d istisna)", ok ? "[GECTI]" : "[KALDI]", orta); yaz(ok);
        if (hata == 0) $display("SONUC: TUM TESTLER GECTI (%0d test)", gecti);
        else           $display("SONUC: %0d HATA", hata);
        bitti <= 1'b1;
`ifndef CXXRTL
        $finish;
`endif
    end

    initial bitti = 1'b0;

endmodule
