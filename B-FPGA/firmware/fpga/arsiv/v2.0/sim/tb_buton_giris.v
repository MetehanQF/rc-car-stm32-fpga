// =============================================================================
// tb_buton_giris.v — buton_giris (Kişi 2) için kendi kendini kontrol eden testbench
//
// CLK_HZ = 50 000 verilir: 1 ms = 50 saat, 20 ms debounce = 1000 saat.
// Senaryo saatli bir adım makinesiyle yürür (gecikme yok); Icarus ve CXXRTL'de
// aynı çalışır. Her adımın sonunda çıkışlar beklenenle karşılaştırılır.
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

    // ---------------- Girişler ----------------
    reg rst = 1'b1;
    reg bas_il = 0, bas_ge = 0, bas_so = 0, bas_sa = 0;   // 1 = basılı
    reg [5:0]  adim = 6'd0;
    reg [31:0] say  = 32'd0;

    // İLERİ: adım 2'de titreşimli basış (ilk 5 ms'de 10 kez açılıp kapanır),
    //        adım 4'te 10 ms'lik kısa gürültü; diğer adımlarda bas_il.
    wire [31:0] dilim = say / 25;
    wire btn_ileri_n = (adim == 6'd2) ? ((say < 250) ? dilim[0] : 1'b0) :
                       (adim == 6'd4) ? !(say >= 1 && say < 10 * MS) :
                       !bas_il;
    wire btn_geri_n  = !bas_ge;
    wire btn_sol_n   = !bas_so;
    wire btn_sag_n   = !bas_sa;
    // EK2: adım 10..13'te 40 ms basılı + 40 ms bırakılı; adım 14'te 200 ms basılı tutma
    wire btn_ek2_n   = (adim >= 6'd10 && adim <= 6'd13) ? !(say >= 1 && say < 40 * MS) :
                       (adim == 6'd14) ? !(say >= 1 && say < 200 * MS) : 1'b1;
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

    // ---------------- Ölçümler (her adımda sıfırlanır) ----------------
    reg        ileri_d = 0, ses_d = 0;
    reg [1:0]  hiz_d = 0;
    reg [15:0] ileri_kenar = 0, ses_kenar = 0, hiz_degisim = 0;
    reg [31:0] ileri_ilk = 0;              // İLERİ'nin ilk 1 olduğu an (adım içi saat)

    // ---------------- Adım süreleri ----------------
    reg [31:0] sure;
    always @* begin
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
            default: sure = 40 * MS;
        endcase
    end

    reg [7:0] hata = 0, gecti = 0;
    reg       ok;

    always @(posedge clk) begin
        ileri_d <= ileri; ses_d <= korna_ses; hiz_d <= hiz;

        if (say == 0) begin
            // ---- adım başı: girişleri ver, ölçümleri sıfırla ----
            ileri_kenar <= 0; ses_kenar <= 0; hiz_degisim <= 0; ileri_ilk <= 0;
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
                default: ;
            endcase
            say <= 1;
        end else begin
            // ---- adım boyunca ölç ----
            if (ileri & ~ileri_d) begin
                ileri_kenar <= ileri_kenar + 1;
                if (ileri_kenar == 0) ileri_ilk <= say;
            end
            if (korna_ses & ~ses_d & say >= 30 * MS) ses_kenar <= ses_kenar + 1;   // son 10 ms
            if (hiz != hiz_d) hiz_degisim <= hiz_degisim + 1;

            if (say == sure) begin
                // ---- adım sonu: kontrol ----
                case (adim)
                    6'd0:  ok = !ileri && !geri && !sol && !sag && !buton_basili && !korna && hiz == 0;
                    6'd1:  ok = !ileri && !geri && !sol && !sag && !buton_basili && hiz == 0;
                    6'd2:  ok = ileri && ileri_kenar == 1 && ileri_ilk >= 250 + 20 * MS && ileri_ilk <= 250 + 20 * MS + 5;
                    6'd3:  ok = !ileri && !buton_basili;
                    6'd4:  ok = ileri_kenar == 0 && !ileri;
                    6'd5:  ok = !ileri && !geri && !buton_basili;
                    6'd6:  ok = !sol && !sag && !buton_basili;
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
                    default: ok = 1'b1;
                endcase

                case (adim)
                    6'd0:  $display("%s  1. Reset: tum cikislar 0, hiz kademesi 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd1:  $display("%s  2. Hicbir buton basili degil (30 ms): cikislar 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd2:  $display("%s  3. Titresimli basis (5 ms'de 10 kez): tek temiz gecis, %0d kenar, kabul anı %0d ms", ok ? "[GECTI]" : "[KALDI]", ileri_kenar, ileri_ilk / MS);
                    6'd3:  $display("%s  4. Temiz birakma: ileri 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd4:  $display("%s  5. 10 ms'lik gurultu (20 ms'den kisa): cikis hic degismedi", ok ? "[GECTI]" : "[KALDI]");
                    6'd5:  $display("%s  6. ILERI + GERI birlikte: ikisi de 0, buton_basili 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd6:  $display("%s  7. SOL + SAG birlikte: ikisi de 0, buton_basili 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd7:  $display("%s  8. Sadece SOL: sol 1, buton_basili 1", ok ? "[GECTI]" : "[KALDI]");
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
                    default: ;
                endcase

                if (ok) gecti <= gecti + 1; else hata <= hata + 1;
                if (adim == 6'd17) begin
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
