// =============================================================================
// tb_buton_giris.v — buton_giris (Kişi 2) için kendi kendini kontrol eden testbench
//
// CLK_HZ = 50 000 verilir: 1 ms = 50 saat, 20 ms debounce = 1000 saat.
// Senaryo saatli bir adım makinesiyle yürür (gecikme yok); Icarus ve CXXRTL'de
// aynı çalışır. Her test adımının sonunda çıkışlar beklenenle karşılaştırılır.
// Hazırlık adımları (kontrol = 0) sadece girişleri hazırlar, test sayılmaz.
//
// Zamanlama (adım içi saat 'say'): pin say = 1'de değişirse iki flip-flop
// senkronlamadan sonra sayaç say = 3'te başlar; 1000 saat kesintisiz aynı kalırsa
// temiz çıkış say = 1003'te değişir (20 ms + 2 senkron saati + 1 kayıt).
// =============================================================================
`timescale 1ns/1ps

module tb_buton_giris
`ifdef CXXRTL
    (input wire clk, output reg bitti);
`else
    ;
    reg clk = 1'b0;
    reg bitti;
    always #10 clk = ~clk;
`endif

    localparam CLK_HZ = 50_000;
    localparam MS     = CLK_HZ / 1000;     // 50 saat
    localparam N      = 20 * MS;           // debounce süresi: 1000 saat
    localparam SON    = 6'd39;             // son adım

    // ---------------- Girişler ----------------
    reg rst = 1'b1;
    reg bas_il = 0, bas_ge = 0, bas_so = 0, bas_sa = 0;   // 1 = basılı
    reg [5:0]  adim = 6'd0;
    reg [31:0] say  = 32'd0;
    reg [4:0]  komb = 5'd0;                // adım 29: 16 kombinasyon
    reg [31:0] k_say = 32'd0;

    // İLERİ: adım 2'de titreşimli basış (ilk 5 ms'de 10 kez açılıp kapanır),
    //        adım 4'te 10 ms'lik kısa gürültü, adım 19..22'de D saatlik tek darbe,
    //        adım 24'te basılıyken 10 ms bırakma; diğer adımlarda bas_il.
    wire [31:0] dilim = say / 25;
    reg  [31:0] darbe;
    always @* begin
        case (adim)
            6'd19:   darbe = 19 * MS;       // 950: reddedilmeli
            6'd20:   darbe = N - 1;         // 999: reddedilmeli
            6'd21:   darbe = N;             // 1000: kabul
            default: darbe = 21 * MS;       // 1050: kabul
        endcase
    end
    wire btn_ileri_n = (adim == 6'd2) ? ((say < 250) ? dilim[0] : 1'b0) :
                       (adim == 6'd4) ? !(say >= 1 && say < 10 * MS) :
                       (adim >= 6'd19 && adim <= 6'd22) ? !(say >= 1 && say <= darbe) :
                       (adim == 6'd24) ? (say >= 1 && say <= 10 * MS) :
                       !bas_il;
    wire btn_geri_n  = !bas_ge;
    wire btn_sol_n   = !bas_so;
    wire btn_sag_n   = !bas_sa;
    // EK2: adım 10..13'te 40 ms basılı + 40 ms bırakılı; adım 14'te 200 ms basılı tutma
    //      adım 30'da üç, adım 32'de iki kez (40 ms basılı, 40 ms bırakılı)
    wire ek2_ilk2    = (say >= 1 && say < 40 * MS) || (say >= 80 * MS && say < 120 * MS);
    wire btn_ek2_n   = (adim >= 6'd10 && adim <= 6'd13) ? !(say >= 1 && say < 40 * MS) :
                       (adim == 6'd14) ? !(say >= 1 && say < 200 * MS) :
                       (adim == 6'd30) ? !(ek2_ilk2 || (say >= 160 * MS && say < 200 * MS)) :
                       (adim == 6'd32) ? !ek2_ilk2 : 1'b1;
    // EK1 (korna): adım 15'te basılı
    wire btn_ek1_n   = (adim == 6'd15) ? 1'b0 : 1'b1;

    // ---------------- Test edilen modül ----------------
    wire ileri, geri, sol, sag, buton_basili, korna, korna_ses;
    wire [1:0] hiz;

    buton_giris #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(20)) dut (
        .clk(clk), .rst(rst),
        .btn_ileri_n(btn_ileri_n), .btn_geri_n(btn_geri_n),
        .btn_sol_n(btn_sol_n), .btn_sag_n(btn_sag_n),
        .btn_ek1_n(btn_ek1_n), .btn_ek2_n(btn_ek2_n),
        .ileri(ileri), .geri(geri), .sol(sol), .sag(sag), .buton_basili(buton_basili),
        .korna(korna), .korna_ses(korna_ses), .hiz(hiz)
    );

    // ---------------- Bağımsız referans model (16 kombinasyon) ----------------
    // Gereksinim G2/G3 (v2.1): çelişen çift yön çıkışlarını iptal eder, ama
    // herhangi bir yön butonu basılıysa buton_basili = 1 (buton modu korunur).
    wire [3:0] kb = komb[3:0];             // {il, ge, so, sa}
    wire ref_il = kb[3] & ~kb[2], ref_ge = kb[2] & ~kb[3];
    wire ref_so = kb[1] & ~kb[0], ref_sa = kb[0] & ~kb[1];
    wire ref_bb = |kb;
    reg  [4:0] komb_dogru = 0;

    // ---------------- Ölçümler (her adımda sıfırlanır) ----------------
    reg        ileri_d = 0, ses_d = 0;
    reg [1:0]  hiz_d = 0;
    reg [15:0] ileri_kenar = 0, ileri_dusus = 0, ses_kenar = 0, hiz_degisim = 0;
    reg [31:0] ileri_ilk = 0, dusus_ilk = 0;   // ilk yükselme / düşme anı (adım içi saat)
    reg        rst_icinde_temiz = 1;           // reset sürerken çıkışlar hep 0 mı
    reg [1:0]  hiz_once = 0;                   // adım başındaki kademe

    // ---------------- Adım süreleri ve kontrol bayrağı ----------------
    reg [31:0] sure;
    reg        kontrol;
    always @* begin
        kontrol = 1'b1;
        case (adim)
            6'd0:  sure = 5;              // reset
            6'd1:  sure = 30 * MS;        // bekleme
            6'd2:  sure = 60 * MS;        // titreşimli basış
            6'd3:  sure = 40 * MS;        // temiz bırakma
            6'd4:  sure = 50 * MS;        // 10 ms gürültü
            6'd10, 6'd11, 6'd12, 6'd13: sure = 80 * MS;
            6'd14: sure = 240 * MS;
            6'd15: sure = 40 * MS;
            6'd17: sure = 3;
            6'd18: begin sure = 30 * MS; kontrol = 1'b0; end      // reset bitti, bekle
            6'd19, 6'd20, 6'd21, 6'd22: sure = 80 * MS;
            6'd23: begin sure = 40 * MS; kontrol = 1'b0; end      // İLERİ basılı, kabul edilsin
            6'd24: sure = 40 * MS;
            6'd25: sure = 40 * MS;
            6'd26: begin sure = 40 * MS; kontrol = 1'b0; end      // İLERİ basılı
            6'd27: sure = 3;                                      // basılıyken reset
            6'd28: sure = 40 * MS;
            6'd29: sure = 16 * 25 * MS + 2;                       // 16 kombinasyon x 25 ms
            6'd30: begin sure = 240 * MS; kontrol = 1'b0; end     // EK2 x3 -> kademe 3
            6'd31: sure = 3;                                      // K3'te reset
            6'd32: begin sure = 160 * MS; kontrol = 1'b0; end     // EK2 x2 -> kademe 2
            6'd33: sure = 3;                                      // K2'de reset
            6'd34: begin sure = 10 * MS; kontrol = 1'b0; end      // İLERİ basıldı, sayıyor (BASILIYOR)
            6'd35: sure = 3;                                      // BASILIYOR'da reset
            6'd36: sure = 40 * MS;                                // reset sonrası yeniden 20 ms
            6'd37: begin sure = 10 * MS; kontrol = 1'b0; end      // bırakıldı, sayıyor (BIRAKILIYOR)
            6'd38: sure = 3;                                      // BIRAKILIYOR'da reset
            6'd39: sure = 40 * MS;                                // reset sonrası bırakılı kalır
            default: sure = 40 * MS;
        endcase
    end

    reg [7:0] hata = 0, gecti = 0;
    reg       ok;

    always @(posedge clk) begin
        ileri_d <= ileri; ses_d <= korna_ses; hiz_d <= hiz;

        if (say == 0) begin
            // ---- adım başı: girişleri ver, ölçümleri sıfırla ----
            ileri_kenar <= 0; ileri_dusus <= 0; ses_kenar <= 0; hiz_degisim <= 0;
            ileri_ilk <= 0; dusus_ilk <= 0; rst_icinde_temiz <= 1; hiz_once <= hiz;
            komb <= 0; k_say <= 0; komb_dogru <= 0;
            case (adim)
                6'd0:  rst <= 1'b1;
                6'd1:  rst <= 1'b0;
                6'd3:  bas_il <= 0;
                6'd5:  begin bas_il <= 1; bas_ge <= 1; end
                6'd6:  begin bas_il <= 0; bas_ge <= 0; bas_so <= 1; bas_sa <= 1; end
                6'd7:  begin bas_sa <= 0; end
                6'd8:  begin bas_so <= 0; bas_ge <= 1; end
                6'd9:  begin bas_ge <= 0; end
                6'd17: rst <= 1'b1;
                6'd18: rst <= 1'b0;
                6'd23: bas_il <= 1;
                6'd25: bas_il <= 0;
                6'd26: bas_il <= 1;
                6'd27: rst <= 1'b1;
                6'd28: rst <= 1'b0;
                6'd29: begin bas_il <= 0; bas_ge <= 0; bas_so <= 0; bas_sa <= 0; end
                6'd31, 6'd33, 6'd35, 6'd38: rst <= 1'b1;
                6'd32: rst <= 1'b0;
                6'd34: begin rst <= 1'b0; bas_il <= 1; end
                6'd36: rst <= 1'b0;                       // İLERİ hâlâ basılı
                6'd37: bas_il <= 0;
                6'd39: rst <= 1'b0;
                default: ;
            endcase
            say <= 1;
        end else begin
            // ---- adım boyunca ölç ----
            if (ileri & ~ileri_d) begin
                ileri_kenar <= ileri_kenar + 1;
                if (ileri_kenar == 0) ileri_ilk <= say;
            end
            if (~ileri & ileri_d) begin
                ileri_dusus <= ileri_dusus + 1;
                if (ileri_dusus == 0) dusus_ilk <= say;
            end
            if (korna_ses & ~ses_d & say >= 30 * MS) ses_kenar <= ses_kenar + 1;   // son 10 ms
            if (hiz != hiz_d) hiz_degisim <= hiz_degisim + 1;
            if (rst && say >= 2 && (ileri | geri | sol | sag | buton_basili | korna)) rst_icinde_temiz <= 0;   // senkron reset 1 saat sonra etkili

            // adım 29: her 25 ms'de bir kombinasyon; pencere sonunda referansla karşılaştır
            if (adim == 6'd29) begin
                if (k_say == 25 * MS - 1) begin
                    if (ileri == ref_il && geri == ref_ge && sol == ref_so && sag == ref_sa && buton_basili == ref_bb)
                        komb_dogru <= komb_dogru + 1;
                    else
                        $display("        kombinasyon %b: ileri=%b geri=%b sol=%b sag=%b basili=%b (beklenen %b%b%b%b %b)",
                                 kb, ileri, geri, sol, sag, buton_basili, ref_il, ref_ge, ref_so, ref_sa, ref_bb);
                    k_say <= 0;
                    komb  <= komb + 1;
                    {bas_il, bas_ge, bas_so, bas_sa} <= komb[3:0] + 4'd1;
                end else
                    k_say <= k_say + 1;
            end

            if (say == sure) begin
                // ---- adım sonu: kontrol ----
                case (adim)
                    6'd0:  ok = !ileri && !geri && !sol && !sag && !buton_basili && !korna && hiz == 0;
                    6'd1:  ok = !ileri && !geri && !sol && !sag && !buton_basili && hiz == 0;
                    6'd2:  ok = ileri && ileri_kenar == 1 && ileri_ilk == 249 + N + 3;
                    6'd3:  ok = !ileri && !buton_basili;
                    6'd4:  ok = ileri_kenar == 0 && !ileri;
                    6'd5:  ok = !ileri && !geri && buton_basili;
                    6'd6:  ok = !sol && !sag && buton_basili;
                    6'd7:  ok = sol && !sag && !ileri && !geri && buton_basili;
                    6'd8:  ok = geri && !sol && !ileri && buton_basili;
                    6'd9:  ok = !ileri && !geri && !sol && !sag && !buton_basili;
                    6'd10: ok = hiz == 2'd1;
                    6'd11: ok = hiz == 2'd2;
                    6'd12: ok = hiz == 2'd3;
                    6'd13: ok = hiz == 2'd0;
                    6'd14: ok = hiz == 2'd1 && hiz_degisim == 1;
                    6'd15: ok = korna && ses_kenar >= 18 && ses_kenar <= 23;
                    6'd16: ok = !korna && !korna_ses;
                    6'd17: ok = hiz == 2'd0 && !korna;
                    6'd19: ok = ileri_kenar == 0;
                    6'd20: ok = ileri_kenar == 0;
                    6'd21: ok = ileri_kenar == 1 && ileri_ilk == N + 3;
                    6'd22: ok = ileri_kenar == 1 && ileri_ilk == N + 3;
                    6'd24: ok = ileri && ileri_dusus == 0;
                    6'd25: ok = !ileri && ileri_dusus == 1 && dusus_ilk == N + 3;
                    6'd27: ok = rst_icinde_temiz && !ileri && !buton_basili;
                    6'd28: ok = ileri && buton_basili && ileri_kenar == 1 && ileri_ilk == N + 3;
                    6'd29: ok = komb_dogru == 16;
                    6'd31: ok = hiz_once == 2'd3 && hiz == 2'd0;
                    6'd33: ok = hiz_once == 2'd2 && hiz == 2'd0;
                    6'd35: ok = !ileri && !buton_basili && ileri_kenar == 0;
                    6'd36: ok = ileri && ileri_kenar == 1 && ileri_ilk == N + 3;
                    6'd38: ok = !ileri && !buton_basili && ileri_dusus == 1 && dusus_ilk <= 2;
                    6'd39: ok = !ileri && ileri_kenar == 0;
                    default: ok = 1'b1;
                endcase

                case (adim)
                    6'd0:  $display("%s  1. Reset: tum cikislar 0, hiz kademesi 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd1:  $display("%s  2. Hicbir buton basili degil (30 ms): cikislar 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd2:  $display("%s  3. Titresimli basis (5 ms'de 10 kez): tek temiz gecis, %0d kenar, kabul son titresimden %0d saat sonra (beklenen %0d)", ok ? "[GECTI]" : "[KALDI]", ileri_kenar, ileri_ilk - 249, N + 3);
                    6'd3:  $display("%s  4. Temiz birakma: ileri 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd4:  $display("%s  5. 10 ms'lik gurultu (20 ms'den kisa): cikis hic degismedi", ok ? "[GECTI]" : "[KALDI]");
                    6'd5:  $display("%s  6. ILERI + GERI birlikte: ikisi de 0, buton_basili 1 (buton modu korunur)", ok ? "[GECTI]" : "[KALDI]");
                    6'd6:  $display("%s  7. SOL + SAG birlikte: ikisi de 0, buton_basili 1 (buton modu korunur)", ok ? "[GECTI]" : "[KALDI]");
                    6'd7:  $display("%s  8. SAG birakildi, sadece SOL: sol 1, buton_basili 1", ok ? "[GECTI]" : "[KALDI]");
                    6'd8:  $display("%s  9. Sadece GERI: geri 1, buton_basili 1", ok ? "[GECTI]" : "[KALDI]");
                    6'd9:  $display("%s 10. Hepsi birakildi: cikislar 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd10: $display("%s 11. EK2 1. basis: kademe 0 -> 1 (hiz=%0d)", ok ? "[GECTI]" : "[KALDI]", hiz);
                    6'd11: $display("%s 12. EK2 2. basis: kademe 1 -> 2 (hiz=%0d)", ok ? "[GECTI]" : "[KALDI]", hiz);
                    6'd12: $display("%s 13. EK2 3. basis: kademe 2 -> 3 (hiz=%0d)", ok ? "[GECTI]" : "[KALDI]", hiz);
                    6'd13: $display("%s 14. EK2 4. basis: kademe 3 -> 0, basa dondu (hiz=%0d)", ok ? "[GECTI]" : "[KALDI]", hiz);
                    6'd14: $display("%s 15. EK2 200 ms basili tutuldu: sadece 1 kademe artti (%0d degisim)", ok ? "[GECTI]" : "[KALDI]", hiz_degisim);
                    6'd15: $display("%s 16. EK1 korna basili: korna 1, ses ~2 kHz (%0d kenar / 10 ms)", ok ? "[GECTI]" : "[KALDI]", ses_kenar);
                    6'd16: $display("%s 17. EK1 birakildi: korna 0, ses yok", ok ? "[GECTI]" : "[KALDI]");
                    6'd17: $display("%s 18. Calisirken reset: kademe 0'a dondu", ok ? "[GECTI]" : "[KALDI]");
                    6'd19: $display("%s 19. 19 ms darbe (950 saat): reddedildi, %0d kenar", ok ? "[GECTI]" : "[KALDI]", ileri_kenar);
                    6'd20: $display("%s 20. 20 ms - 1 saat darbe (999 saat): reddedildi, %0d kenar", ok ? "[GECTI]" : "[KALDI]", ileri_kenar);
                    6'd21: $display("%s 21. Tam 20 ms darbe (1000 saat): kabul, gecikme %0d saat (beklenen %0d)", ok ? "[GECTI]" : "[KALDI]", ileri_ilk, N + 3);
                    6'd22: $display("%s 22. 21 ms darbe (1050 saat): kabul, gecikme %0d saat", ok ? "[GECTI]" : "[KALDI]", ileri_ilk);
                    6'd24: $display("%s 23. Basiliyken 10 ms birakma (yarim kalan birakis): cikis hic dusmedi", ok ? "[GECTI]" : "[KALDI]");
                    6'd25: $display("%s 24. Temiz birakma gecikmesi: %0d saat (beklenen %0d = 20 ms + 3)", ok ? "[GECTI]" : "[KALDI]", dusus_ilk, N + 3);
                    6'd27: $display("%s 25. Buton basiliyken reset: reset suresince cikislar 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd28: $display("%s 26. Reset bitince basili buton 20 ms sonra kabul edildi (%0d saat)", ok ? "[GECTI]" : "[KALDI]", ileri_ilk);
                    6'd29: $display("%s 27. 16 yon butonu kombinasyonu referans modelle: %0d/16 dogru", ok ? "[GECTI]" : "[KALDI]", komb_dogru);
                    6'd31: $display("%s 28. Kademe 3'teyken reset: kademe %0d -> %0d", ok ? "[GECTI]" : "[KALDI]", hiz_once, hiz);
                    6'd33: $display("%s 29. Kademe 2'deyken reset: kademe %0d -> %0d", ok ? "[GECTI]" : "[KALDI]", hiz_once, hiz);
                    6'd35: $display("%s 30. Basiliyorken (20 ms sayaci calisirken) reset: cikis 0 kaldi", ok ? "[GECTI]" : "[KALDI]");
                    6'd36: $display("%s 31. ... reset bitince sayac bastan basladi: kabul %0d saat sonra (beklenen %0d)", ok ? "[GECTI]" : "[KALDI]", ileri_ilk, N + 3);
                    6'd38: $display("%s 32. Birakiliyorken reset: cikis %0d saat icinde 0 (BIRAKILI)", ok ? "[GECTI]" : "[KALDI]", dusus_ilk);
                    6'd39: $display("%s 33. Reset sonrasi birakili buton: cikis 0 kaldi", ok ? "[GECTI]" : "[KALDI]");
                    default: ;
                endcase

                if (kontrol) begin
                    if (ok) gecti <= gecti + 1; else hata <= hata + 1;
                end
                if (adim == SON) begin
                    if (hata == 0 && ok) $display("SONUC: TUM TESTLER GECTI (%0d test)", gecti + 1);
                    else                 $display("SONUC: %0d HATA", hata + !ok);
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
