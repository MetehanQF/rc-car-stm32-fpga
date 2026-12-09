// =============================================================================
// tb_motor_pwm.v — motor_pwm (Kişi 1) için kendi kendini kontrol eden testbench.
// Gerçek değerler: PERIYOT 2500 (50 MHz'de 20 kHz), OLU_ZAMAN 100 000 (2 ms).
//
// Sürekli kontroller (bütün test boyunca):
//   - RPWM ve LPWM hiçbir saatte birlikte 1 değil
//   - yön değişiminde iki çıkışın da 0 kaldığı boşluk >= OLU_ZAMAN
// Adım kontrolleri: görev oranı (4 periyotta yüksek kalma), sınırlama, durdurma,
// periyot ortasında hız değişince kısa/bozuk darbe olmaması.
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
    reg        r_oldu = 0, l_oldu = 0;
    reg [31:0] min_bosluk = 32'hFFFF_FFFF;
    reg [31:0] cakisma = 0;
    reg [7:0]  yon_degisimi = 0;

    always @(posedge clk) begin
        zaman <= zaman + 1;
        if (rpwm && lpwm) cakisma <= cakisma + 1;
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
    reg [3:0]  adim = 0;
    reg [31:0] say  = 0;
    reg [31:0] sure;
    reg [31:0] r_yuksek = 0, l_yuksek = 0;     // pencerede yüksek kalma (saat)
    reg [15:0] genislik = 0;                   // RPWM darbe genişliği
    reg        bozuk_darbe = 0, gordu_1000 = 0, gordu_2000 = 0, degisti = 0;

    always @* begin
        case (adim)
            4'd0: sure = 5;
            4'd1: sure = 1000;
            4'd2, 4'd3, 4'd4: sure = OLU_ZAMAN + 3 * PERIYOT + PENCERE;
            4'd5: sure = 3 * PERIYOT + PENCERE;
            4'd6: sure = 10;
            4'd7: sure = OLU_ZAMAN + 10 * PERIYOT;
            4'd8: sure = OLU_ZAMAN + 3 * PERIYOT + PENCERE;
            default: sure = 1;
        endcase
    end

    reg [7:0] hata = 0, gecti = 0;
    reg       ok;

    always @(posedge clk) begin
        if (say == 0) begin
            r_yuksek <= 0; l_yuksek <= 0; genislik <= 0;
            bozuk_darbe <= 0; gordu_1000 <= 0; gordu_2000 <= 0; degisti <= 0;
            case (adim)
                4'd0: begin rst <= 1; hiz <= 0; end
                4'd1: rst <= 0;
                4'd2: hiz <=  16'sd1250;
                4'd3: hiz <= -16'sd750;
                4'd4: hiz <=  16'sd2500;
                4'd5: hiz <=  16'sd3000;
                4'd6: hiz <=  16'sd0;
                4'd7: hiz <=  16'sd1000;
                4'd8: hiz <= -16'sd32768;
                default: ;
            endcase
            say <= 1;
        end else begin
            // son PENCERE saatte görev oranını ölç (kontrol saati say == sure hariç)
            if (say >= sure - PENCERE && say < sure) begin
                if (rpwm) r_yuksek <= r_yuksek + 1;
                if (lpwm) l_yuksek <= l_yuksek + 1;
            end
            if (adim == 4'd6 && say > 3) begin
                if (rpwm) r_yuksek <= r_yuksek + 1;
                if (lpwm) l_yuksek <= l_yuksek + 1;
            end
            // adım 7: periyodun ortasında (sayac = 1234) hız 1000 -> 2000;
            // bütün darbeler ya 1000 ya 2000 saat olmalı, arada bozuk darbe yok
            if (adim == 4'd7) begin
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

            if (say == sure) begin
                case (adim)
                    4'd0: ok = !rpwm && !lpwm;
                    4'd1: ok = !rpwm && !lpwm;
                    4'd2: ok = r_yuksek == 4 * 1250 && l_yuksek == 0;
                    4'd3: ok = l_yuksek == 4 * 750 && r_yuksek == 0;
                    4'd4: ok = r_yuksek == PENCERE && l_yuksek == 0;
                    4'd5: ok = r_yuksek == PENCERE && l_yuksek == 0;
                    4'd6: ok = r_yuksek == 0 && l_yuksek == 0;
                    4'd7: ok = degisti && gordu_1000 && gordu_2000 && !bozuk_darbe;
                    4'd8: ok = l_yuksek == PENCERE && r_yuksek == 0;
                    default: ok = 1;
                endcase
                case (adim)
                    4'd0: $display("%s  1. Reset: RPWM=0 LPWM=0", ok ? "[GECTI]" : "[KALDI]");
                    4'd1: $display("%s  2. hiz=0: iki cikis da 0", ok ? "[GECTI]" : "[KALDI]");
                    4'd2: $display("%s  3. hiz=+1250: RPWM %%50 (%0d/%0d saat), LPWM 0", ok ? "[GECTI]" : "[KALDI]", r_yuksek, PENCERE);
                    4'd3: $display("%s  4. hiz=-750: yon degisti, LPWM %%30 (%0d/%0d saat), RPWM 0", ok ? "[GECTI]" : "[KALDI]", l_yuksek, PENCERE);
                    4'd4: $display("%s  5. hiz=+2500: RPWM %%100 (%0d/%0d saat)", ok ? "[GECTI]" : "[KALDI]", r_yuksek, PENCERE);
                    4'd5: $display("%s  6. hiz=+3000 (periyottan buyuk): %%100'e sinirlandi", ok ? "[GECTI]" : "[KALDI]");
                    4'd6: $display("%s  7. hiz=0: cikislar 3 saat icinde 0 (dur hemen)", ok ? "[GECTI]" : "[KALDI]");
                    4'd7: $display("%s  8. Periyot ortasinda 1000->2000: darbeler sadece 1000 ve 2000 saat, bozuk darbe yok", ok ? "[GECTI]" : "[KALDI]");
                    4'd8: $display("%s  9. hiz=-32768 (en kucuk deger): LPWM %%100'e sinirlandi, tasma yok", ok ? "[GECTI]" : "[KALDI]");
                    default: ;
                endcase
                if (ok) gecti <= gecti + 1; else hata <= hata + 1;

                if (adim == 4'd8) begin
                    $display("%s 10. Butun test boyunca RPWM ve LPWM hic birlikte 1 olmadi (%0d cakisma)",
                             cakisma == 0 ? "[GECTI]" : "[KALDI]", cakisma);
                    $display("%s 11. %0d yon degisiminde en kisa bosluk %0d saat = %0d us (gereken %0d)",
                             (min_bosluk >= OLU_ZAMAN && yon_degisimi >= 3) ? "[GECTI]" : "[KALDI]",
                             yon_degisimi, min_bosluk, min_bosluk / 50, OLU_ZAMAN);
                    if (hata == 0 && ok && cakisma == 0 && min_bosluk >= OLU_ZAMAN && yon_degisimi >= 3)
                        $display("SONUC: TUM TESTLER GECTI (%0d test)", gecti + 3);
                    else
                        $display("SONUC: HATA VAR");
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
