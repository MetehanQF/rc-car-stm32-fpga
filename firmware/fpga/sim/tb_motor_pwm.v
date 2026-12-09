// =============================================================================
// tb_motor_pwm.v — motor_pwm (Kişi 1) için kendi kendini kontrol eden testbench.
// Gerçek değerler: PERIYOT 2500 (50 MHz'de 20 kHz), OLU_ZAMAN 100 000 (2 ms).
//
// Sürekli kontroller (bütün test boyunca):
//   - RPWM ve LPWM hiçbir saatte birlikte 1 değil
//   - yön değişiminde iki çıkışın da 0 kaldığı boşluk >= OLU_ZAMAN
//   - her darbe periyot başında başlıyor (periyot ortasında başlayan kısa darbe yok)
// Adım kontrolleri: görev oranı (4 periyotta yüksek kalma), sınırlama, durdurma,
// periyot ortasında hız ve yön değişimi, bekleme sırasında hedef değişimi,
// çalışırken reset, art arda hızlı yön değişimi.
//
// Zamanlama: çıkış kayıtlıdır; sayaç s iken hesaplanan değer bir sonraki saatte
// görünür. Periyot başında başlayan bir darbenin ilk yüksek örneğinde sayac = 1
// (önceki görev oranı 0 ise 2) okunur.
// =============================================================================
`timescale 1ns/1ps

module tb_motor_pwm
`ifdef CXXRTL
    (input wire clk, output reg bitti);
`else
    ;
    reg clk = 1'b0;
    reg bitti;
    always #10 clk = ~clk;
`endif

    localparam PERIYOT   = 2500;
    localparam OLU_ZAMAN = 100_000;
    localparam PENCERE   = 4 * PERIYOT;          // ölçüm penceresi: 4 periyot
    localparam SON       = 5'd23;

    reg rst = 1'b1;
    reg signed [15:0] hiz = 0;
    reg [11:0] sayac = 0;                        // top.v'deki ortak sayaç gibi
    always @(posedge clk)
        sayac <= (rst || sayac == PERIYOT - 1) ? 12'd0 : sayac + 12'd1;

    wire rpwm, lpwm;
    motor_pwm #(.PERIYOT(PERIYOT), .OLU_ZAMAN(OLU_ZAMAN)) dut (
        .clk(clk), .rst(rst), .hiz(hiz), .sayac(sayac), .rpwm(rpwm), .lpwm(lpwm));

    // ---------------- Sürekli gözlem ----------------
    reg [31:0] zaman = 0;
    reg [31:0] son_r = 0, son_l = 0;
    reg        r_oldu = 0, l_oldu = 0, r_d = 0, l_d = 0;
    reg [31:0] min_bosluk = 32'hFFFF_FFFF;
    reg [31:0] cakisma = 0, orta_baslangic = 0;
    reg [7:0]  yon_degisimi = 0;

    always @(posedge clk) begin
        zaman <= zaman + 1;
        r_d <= rpwm; l_d <= lpwm;
        if (rpwm && lpwm) cakisma <= cakisma + 1;
        if ((rpwm & ~r_d) || (lpwm & ~l_d))
            if (sayac != 12'd1 && sayac != 12'd2) begin
                orta_baslangic <= orta_baslangic + 1;
                $display("        periyot ortasinda baslayan darbe: zaman=%0d sayac=%0d %s", zaman, sayac, rpwm ? "RPWM" : "LPWM");
            end
        if (rpwm) begin
            if (l_oldu && (!r_oldu || son_l > son_r)) begin      // geri -> ileri geçişi
                if (zaman - son_l < min_bosluk) min_bosluk <= zaman - son_l;
                yon_degisimi <= yon_degisimi + 1;
            end
            son_r <= zaman; r_oldu <= 1;
        end
        if (lpwm) begin
            if (r_oldu && (!l_oldu || son_r > son_l)) begin      // ileri -> geri geçişi
                if (zaman - son_r < min_bosluk) min_bosluk <= zaman - son_r;
                yon_degisimi <= yon_degisimi + 1;
            end
            son_l <= zaman; l_oldu <= 1;
        end
    end

    // ---------------- Adımlar ----------------
    reg [4:0]  adim = 0;
    reg [31:0] say  = 0;
    reg [31:0] sure;
    reg        kontrol;
    reg [31:0] r_yuksek = 0, l_yuksek = 0;     // pencerede yüksek kalma (saat)
    reg [31:0] r_hep = 0, l_hep = 0;           // adımın tamamında yüksek kalma
    reg [15:0] genislik = 0, l_gen = 0;        // darbe genişlikleri
    reg [15:0] l_darbe = 0, l_bozuk = 0;
    reg        bozuk_darbe = 0, gordu_1000 = 0, gordu_2000 = 0, degisti = 0, tetik = 0;
    reg [31:0] t_komut = 0, t_ilk_r = 0, t_ilk_l = 0, t_dusus = 0;
    reg        ilk_r = 0, ilk_l = 0;

    always @* begin
        kontrol = 1'b1;
        case (adim)
            5'd0:  sure = 5;
            5'd1:  sure = 1000;
            5'd2, 5'd3, 5'd4: sure = OLU_ZAMAN + 3 * PERIYOT + PENCERE;
            5'd5:  sure = 3 * PERIYOT + PENCERE;
            5'd6:  sure = 10;
            5'd7:  sure = OLU_ZAMAN + 10 * PERIYOT;
            5'd8:  sure = OLU_ZAMAN + 3 * PERIYOT + PENCERE;
            5'd9:  sure = OLU_ZAMAN + 3 * PERIYOT + PENCERE;      // en küçük görev oranı
            5'd10: sure = 3 * PERIYOT + PENCERE;                  // %75
            5'd11: sure = OLU_ZAMAN + 12 * PERIYOT;               // ters yön, izin periyot ortasında olurdu
            5'd12: sure = OLU_ZAMAN + 12 * PERIYOT;               // beklerken hedef geri döndü
            5'd13: sure = OLU_ZAMAN + 12 * PERIYOT;               // beklerken hız 0
            5'd14: sure = 6 * PERIYOT;                            // uzun duruştan kalkış
            5'd15: sure = 3;                                      // çalışırken reset
            5'd16: sure = OLU_ZAMAN + 3 * PERIYOT + PENCERE;      // reset sonrası
            5'd17: sure = 250_000 + OLU_ZAMAN + 3 * PERIYOT + PENCERE;   // hızlı ardışık yön değişimi
            5'd18: sure = 3;                                      // GERİ'deyken reset
            5'd19: sure = OLU_ZAMAN + 3 * PERIYOT + PENCERE;      // reset sonrası
            5'd20: begin sure = OLU_ZAMAN + 2 * PERIYOT; kontrol = 1'b0; end   // dur: DUR_HAZIR
            5'd21: sure = 3;                                      // DUR_HAZIR'dayken reset
            5'd22: sure = OLU_ZAMAN + 3 * PERIYOT + PENCERE;      // reset sonrası kalkış
            default: sure = 10;
        endcase
    end

    reg [7:0] hata = 0, gecti = 0, no = 0;
    reg       ok;

    always @(posedge clk) begin
        if (say == 0) begin
            r_yuksek <= 0; l_yuksek <= 0; r_hep <= 0; l_hep <= 0; genislik <= 0; l_gen <= 0;
            l_darbe <= 0; l_bozuk <= 0; tetik <= 0; ilk_r <= 0; ilk_l <= 0;
            bozuk_darbe <= 0; gordu_1000 <= 0; gordu_2000 <= 0; degisti <= 0;
            case (adim)
                5'd0:  begin rst <= 1; hiz <= 0; end
                5'd1:  rst <= 0;
                5'd2:  hiz <=  16'sd1250;
                5'd3:  hiz <= -16'sd750;
                5'd4:  hiz <=  16'sd2500;
                5'd5:  hiz <=  16'sd3000;
                5'd6:  hiz <=  16'sd0;
                5'd7:  hiz <=  16'sd1000;
                5'd8:  hiz <= -16'sd32768;
                5'd9:  hiz <=  16'sd1;
                5'd10: hiz <=  16'sd1875;
                5'd13: hiz <=  16'sd1000;                 // GERİ'den: düşür
                5'd15: rst <= 1;
                5'd16: rst <= 0;
                5'd17: begin hiz <= -16'sd1000; t_komut <= zaman; end
                5'd18: rst <= 1;
                5'd19: rst <= 0;
                5'd20: hiz <= 16'sd0;
                5'd21: rst <= 1;
                5'd22: begin rst <= 0; hiz <= 16'sd1000; end
                5'd23: hiz <= 16'sd0;
                default: ;
            endcase
            say <= 1;
        end else begin
            // son PENCERE saatte görev oranını ölç (kontrol saati say == sure hariç)
            if (say >= sure - PENCERE && say < sure) begin
                if (rpwm) r_yuksek <= r_yuksek + 1;
                if (lpwm) l_yuksek <= l_yuksek + 1;
            end
            if (say > 3) begin
                if (rpwm) r_hep <= r_hep + 1;
                if (lpwm) l_hep <= l_hep + 1;
            end
            if (rpwm & ~r_d & !ilk_r) begin ilk_r <= 1; t_ilk_r <= zaman; end
            if (lpwm & ~l_d & !ilk_l) begin ilk_l <= 1; t_ilk_l <= zaman; end

            // adım 7: periyodun ortasında (sayac = 1234) hız 1000 -> 2000;
            // bütün darbeler ya 1000 ya 2000 saat olmalı, arada bozuk darbe yok
            if (adim == 5'd7) begin
                if (!degisti && say > OLU_ZAMAN + 4 * PERIYOT && sayac == 12'd1234) begin
                    hiz <= 16'sd2000; degisti <= 1;
                end
                if (rpwm) genislik <= genislik + 1;
                else if (genislik != 0) begin
                    if (genislik == 16'd1000) gordu_1000 <= 1;
                    else if (genislik == 16'd2000) gordu_2000 <= 1;
                    else bozuk_darbe <= 1;
                    genislik <= 0;
                end
            end
            // adım 11: İLERİ'de, sayac = 100 iken -1000 iste. 2 ms = tam 40 periyot olduğu
            // için v2.0'da izin periyodun ortasında (sayac ~ 102) gelirdi.
            if (adim == 5'd11 && !tetik && say > 10 && sayac == 12'd100) begin
                hiz <= -16'sd1000; tetik <= 1; t_dusus <= zaman;
            end
            if (adim == 5'd11) begin
                if (lpwm) l_gen <= l_gen + 1;
                else if (l_gen != 0) begin
                    l_darbe <= l_darbe + 1;
                    if (l_gen != 16'd1000) l_bozuk <= l_bozuk + 1;
                    l_gen <= 0;
                end
            end
            // adım 12: GERİ'de; +1000 iste (dur), 1 ms sonra yine -1000 (geri dön)
            if (adim == 5'd12 && say == 2)       begin hiz <= 16'sd1000; t_dusus <= zaman; end
            if (adim == 5'd12 && say == 50_000)  hiz <= -16'sd1000;
            // adım 13: GERİ'den +1000 ile düştü, 1 ms sonra hız 0
            if (adim == 5'd13 && say == 50_000)  hiz <= 16'sd0;
            // adım 14: uzun duruştan sonra periyot ortasında (sayac = 1234) +1000
            if (adim == 5'd14 && !tetik && sayac == 12'd1234) begin hiz <= 16'sd1000; tetik <= 1; t_komut <= zaman; end
            // adım 17: her 0,5 ms'de bir yön değişir (10 kez), sonra -1000'de kalır
            if (adim == 5'd17 && say % 25_000 == 0 && say <= 250_000) hiz <= -hiz;

            if (say == sure) begin
                case (adim)
                    5'd0:  ok = !rpwm && !lpwm;
                    5'd1:  ok = !rpwm && !lpwm;
                    5'd2:  ok = r_yuksek == 4 * 1250 && l_yuksek == 0;
                    5'd3:  ok = l_yuksek == 4 * 750 && r_yuksek == 0;
                    5'd4:  ok = r_yuksek == PENCERE && l_yuksek == 0;
                    5'd5:  ok = r_yuksek == PENCERE && l_yuksek == 0;
                    5'd6:  ok = r_hep == 0 && l_hep == 0;
                    5'd7:  ok = degisti && gordu_1000 && gordu_2000 && !bozuk_darbe;
                    5'd8:  ok = l_yuksek == PENCERE && r_yuksek == 0;
                    5'd9:  ok = r_yuksek == 4 && l_yuksek == 0;
                    5'd10: ok = r_yuksek == 4 * 1875 && l_yuksek == 0;
                    5'd11: ok = tetik && l_darbe >= 8 && l_bozuk == 0 && t_ilk_l - t_dusus >= OLU_ZAMAN;
                    5'd12: ok = r_hep == 0 && ilk_l && t_ilk_l - t_dusus >= OLU_ZAMAN && l_yuksek == 4 * 1000;
                    5'd13: ok = r_hep == 0 && l_hep <= PERIYOT;           // düşüş anındaki yarım darbe dışında çıkış yok
                    5'd14: ok = tetik && ilk_r && t_ilk_r - t_komut <= PERIYOT + 2 && r_yuksek == 4 * 1000;
                    5'd15: ok = !rpwm && !lpwm;
                    5'd16: ok = ilk_r && t_ilk_r - (zaman - say) >= OLU_ZAMAN && r_yuksek == 4 * 1000;
                    5'd17: ok = l_yuksek == 4 * 1000 && r_yuksek == 0;
                    5'd18: ok = !rpwm && !lpwm;
                    5'd19: ok = ilk_l && t_ilk_l - (zaman - say) >= OLU_ZAMAN && l_yuksek == 4 * 1000;
                    5'd21: ok = !rpwm && !lpwm;
                    5'd22: ok = ilk_r && t_ilk_r - (zaman - say) >= OLU_ZAMAN && r_yuksek == 4 * 1000;
                    default: ok = 1;
                endcase
                if (adim != SON && kontrol) begin
                    no = no + 1;
                    case (adim)
                        5'd0:  $display("%s %2d. Reset: RPWM=0 LPWM=0", ok ? "[GECTI]" : "[KALDI]", no);
                        5'd1:  $display("%s %2d. hiz=0 (%%0): iki cikis da 0", ok ? "[GECTI]" : "[KALDI]", no);
                        5'd2:  $display("%s %2d. hiz=+1250: RPWM %%50 (%0d/%0d saat), LPWM 0", ok ? "[GECTI]" : "[KALDI]", no, r_yuksek, PENCERE);
                        5'd3:  $display("%s %2d. hiz=-750: yon degisti, LPWM %%30 (%0d/%0d saat), RPWM 0", ok ? "[GECTI]" : "[KALDI]", no, l_yuksek, PENCERE);
                        5'd4:  $display("%s %2d. hiz=+2500: RPWM %%100 (%0d/%0d saat)", ok ? "[GECTI]" : "[KALDI]", no, r_yuksek, PENCERE);
                        5'd5:  $display("%s %2d. hiz=+3000 (periyottan buyuk): %%100'e sinirlandi", ok ? "[GECTI]" : "[KALDI]", no);
                        5'd6:  $display("%s %2d. %%100'den hiz=0: cikislar 3 saat icinde 0 (dur hemen)", ok ? "[GECTI]" : "[KALDI]", no);
                        5'd7:  $display("%s %2d. Periyot ortasinda 1000->2000: darbeler sadece 1000 ve 2000 saat, bozuk darbe yok", ok ? "[GECTI]" : "[KALDI]", no);
                        5'd8:  $display("%s %2d. hiz=-32768 (en kucuk deger): LPWM %%100'e sinirlandi, tasma yok", ok ? "[GECTI]" : "[KALDI]", no);
                        5'd9:  $display("%s %2d. hiz=+1 (en kucuk sifir olmayan): periyotta 1 saat (%0d/%0d)", ok ? "[GECTI]" : "[KALDI]", no, r_yuksek, PENCERE);
                        5'd10: $display("%s %2d. hiz=+1875: RPWM %%75 (%0d/%0d saat)", ok ? "[GECTI]" : "[KALDI]", no, r_yuksek, PENCERE);
                        5'd11: $display("%s %2d. Ters yon izni periyot ortasina dusecekken: %0d LPWM darbesinin %0d'i 1000 saatten farkli, ilk darbe %0d saat sonra", ok ? "[GECTI]" : "[KALDI]", no, l_darbe, l_bozuk, t_ilk_l - t_dusus);
                        5'd12: $display("%s %2d. Beklerken hedef geri dondu (GERI->ileri istegi->GERI): RPWM hic yok, LPWM %0d saat sonra", ok ? "[GECTI]" : "[KALDI]", no, t_ilk_l - t_dusus);
                        5'd13: $display("%s %2d. Beklerken hiz 0 oldu: bekleme bitince de cikis yok (R %0d, L %0d saat)", ok ? "[GECTI]" : "[KALDI]", no, r_hep, l_hep);
                        5'd14: $display("%s %2d. Uzun durustan periyot ortasinda kalkis: ilk darbe %0d saat sonra, periyot basinda", ok ? "[GECTI]" : "[KALDI]", no, t_ilk_r - t_komut);
                        5'd15: $display("%s %2d. Calisirken reset: iki cikis da 0", ok ? "[GECTI]" : "[KALDI]", no);
                        5'd16: $display("%s %2d. Reset sonrasi: cikis %0d saat sonra basladi (>= %0d), %%40", ok ? "[GECTI]" : "[KALDI]", no, t_ilk_r - (zaman - say), OLU_ZAMAN);
                        5'd17: $display("%s %2d. 0,5 ms arayla 10 hizli yon degisimi: sonunda LPWM %%40 (%0d/%0d)", ok ? "[GECTI]" : "[KALDI]", no, l_yuksek, PENCERE);
                        5'd18: $display("%s %2d. GERI'deyken reset: iki cikis da 0", ok ? "[GECTI]" : "[KALDI]", no);
                        5'd19: $display("%s %2d. ... reset sonrasi LPWM %0d saat sonra basladi (>= %0d), %%40", ok ? "[GECTI]" : "[KALDI]", no, t_ilk_l - (zaman - say), OLU_ZAMAN);
                        5'd21: $display("%s %2d. DUR_HAZIR'dayken reset: cikislar 0", ok ? "[GECTI]" : "[KALDI]", no);
                        5'd22: $display("%s %2d. ... reset 2 ms beklemeyi yeniden baslatti: kalkis %0d saat sonra (>= %0d)", ok ? "[GECTI]" : "[KALDI]", no, t_ilk_r - (zaman - say), OLU_ZAMAN);
                        default: ;
                    endcase
                    if (ok) gecti = gecti + 1; else hata = hata + 1;
                end

                if (adim == SON) begin
                    ok = cakisma == 0;
                    $display("%s %2d. Butun test boyunca RPWM ve LPWM hic birlikte 1 olmadi (%0d cakisma)", ok ? "[GECTI]" : "[KALDI]", no + 1, cakisma);
                    if (ok) gecti = gecti + 1; else hata = hata + 1;
                    ok = min_bosluk >= OLU_ZAMAN && yon_degisimi >= 5;
                    $display("%s %2d. %0d yon degisiminde en kisa bosluk %0d saat = %0d us (gereken %0d)",
                             ok ? "[GECTI]" : "[KALDI]", no + 2, yon_degisimi, min_bosluk, min_bosluk / 50, OLU_ZAMAN);
                    if (ok) gecti = gecti + 1; else hata = hata + 1;
                    ok = orta_baslangic == 0;
                    $display("%s %2d. Butun darbeler periyot basinda basladi (%0d darbe ortada basladi)", ok ? "[GECTI]" : "[KALDI]", no + 3, orta_baslangic);
                    if (ok) gecti = gecti + 1; else hata = hata + 1;
                    if (hata == 0) $display("SONUC: TUM TESTLER GECTI (%0d test)", gecti);
                    else           $display("SONUC: %0d HATA", hata);
                    bitti <= 1'b1;
`ifndef CXXRTL
                    $finish;
`endif
                end
                adim <= adim + 1;
                say  <= 0;
            end else
                say <= say + 1;
        end
    end

    initial bitti = 1'b0;

endmodule
