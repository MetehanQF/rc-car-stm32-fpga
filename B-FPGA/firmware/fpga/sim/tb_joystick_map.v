// =============================================================================
// tb_joystick_map.v — joystick_map (Kişi 3) için kapsamlı (exhaustive) testbench.
// 0..4095 arasındaki 4096 ham değerin hepsi uygulanır; çıkış, testbench'teki
// bağımsız referansla karşılaştırılır:
//   mag = |raw - 2048|;  mag <= 200 ise 0
//   ideal = 2500 * (mag - 200) / span   (span: + yönde 1847, - yönde 1848)
//   kabul: floor(ideal) <= |out| <= floor(ideal) + 1  ve  |out| <= 2500
// RTL Q12 tavanlı kazanç kullanır; referans ise doğrudan oran hesabıdır.
// Değerler merkezden dışa doğru çiftler halinde uygulanır: 2048, 2049, 2047,
// 2050, 2046, ... 4095, 1; en sonda 0. Böylece simetri ve monotonluk her
// adımda bir önceki değerle karşılaştırılabilir.
// =============================================================================
`timescale 1ns/1ps

module tb_joystick_map
`ifdef CXXRTL
    (input wire clk, output reg bitti);
`else
    ;
    reg clk = 1'b0;
    reg bitti;
    always #10 clk = ~clk;
`endif

    reg  [11:0] raw = 12'd2048;
    wire signed [15:0] out;

    joystick_map #(.CENTER(2048), .DEADZONE(200), .OUT_MAX(2500)) dut (.clk(clk), .raw(raw), .out(out));

    // k = 0: 2048; k tek: 2048 + j; k çift (>0): 2048 - j; j = (k + 1) / 2
    reg  [12:0] k = 0;
    wire [11:0] j = (k + 13'd1) >> 1;
    wire [11:0] siradaki = (k == 0) ? 12'd2048 : (k[0] ? 12'd2048 + j : 12'd2048 - j);

    integer mag, span, alt, mutlak_out, fark;
    reg     neg;
    reg [1:0]  faz = 0;
    reg [15:0] adet = 0, olu_dogru = 0, ref_dogru = 0, monoton_hata = 0;
    reg [15:0] onceki_pos = 0, onceki_neg = 0, son_pos = 0;
    reg signed [15:0] o_1847 = 99, o_1848 = 99, o_2248 = 99, o_2249 = 99, o_0 = 0, o_2048 = 99, o_4095 = 0;
    integer asimetri_max = 0;
    reg [7:0] hata = 0, gecti = 0;
    reg ok;

    always @(posedge clk) begin
        faz <= faz + 1;
        if (adet < 16'd4096) begin
            if (faz == 2'd0) raw <= siradaki;
            if (faz == 2'd3) begin
                neg  = (raw < 12'd2048);
                mag  = neg ? 2048 - raw : raw - 2048;
                span = neg ? 1848 : 1847;
                mutlak_out = (out < 0) ? -out : out;
                if (mag <= 200) begin
                    if (out == 0) begin olu_dogru = olu_dogru + 1; ref_dogru = ref_dogru + 1; end
                end else begin
                    alt = (2500 * (mag - 200)) / span;           // floor(ideal)
                    if (mutlak_out >= alt && mutlak_out <= alt + 1 && mutlak_out <= 2500 &&
                        ((neg && out < 0) || (!neg && out > 0)))
                        ref_dogru = ref_dogru + 1;
                    else
                        $display("        raw=%0d out=%0d referans |out| %0d..%0d", raw, out, alt, alt + 1);
                end
                // monotonluk: her yönde |out| merkezden uzaklaştıkça azalmamalı
                if (raw > 12'd2048) begin
                    if (mutlak_out < onceki_pos) monoton_hata = monoton_hata + 1;
                    onceki_pos = mutlak_out;
                    son_pos    = mutlak_out;
                end else if (raw < 12'd2048) begin
                    if (mutlak_out < onceki_neg) monoton_hata = monoton_hata + 1;
                    onceki_neg = mutlak_out;
                    // simetri: aynı j için + yöndeki değer bir önceki adımda ölçüldü
                    if (mag <= 2047) begin
                        fark = mutlak_out - son_pos;
                        if (fark < 0) fark = -fark;
                        if (fark > asimetri_max) asimetri_max = fark;
                    end
                end
                case (raw)
                    12'd0:    o_0    = out;
                    12'd1847: o_1847 = out;
                    12'd1848: o_1848 = out;
                    12'd2048: o_2048 = out;
                    12'd2248: o_2248 = out;
                    12'd2249: o_2249 = out;
                    12'd4095: o_4095 = out;
                    default: ;
                endcase
                adet <= adet + 1;
                k    <= k + 1;
            end
        end else if (faz == 2'd3) begin
            ok = olu_dogru == 401;
            $display("%s 1. Olu bolge (1848..2248, 401 deger): hepsi 0 (%0d/401)", ok ? "[GECTI]" : "[KALDI]", olu_dogru);
            if (ok) gecti = gecti + 1; else hata = hata + 1;
            ok = o_1847 == -1 && o_1848 == 0 && o_2248 == 0 && o_2249 == 1;
            $display("%s 2. Olu bolge siniri: 1847 -> %0d, 1848 -> %0d, 2248 -> %0d, 2249 -> %0d", ok ? "[GECTI]" : "[KALDI]", o_1847, o_1848, o_2248, o_2249);
            if (ok) gecti = gecti + 1; else hata = hata + 1;
            ok = o_0 == -2500 && o_4095 == 2500 && o_2048 == 0;
            $display("%s 3. Uc ve merkez degerler: 0 -> %0d, 2048 -> %0d, 4095 -> %0d", ok ? "[GECTI]" : "[KALDI]", o_0, o_2048, o_4095);
            if (ok) gecti = gecti + 1; else hata = hata + 1;
            ok = ref_dogru == 4096;
            $display("%s 4. 4096 degerin hepsi bagimsiz referansla uyumlu (fark <= 1): %0d/4096", ok ? "[GECTI]" : "[KALDI]", ref_dogru);
            if (ok) gecti = gecti + 1; else hata = hata + 1;
            ok = monoton_hata == 0;
            $display("%s 5. Her yonde |cikis| merkezden uzaklastikca artiyor (%0d ihlal)", ok ? "[GECTI]" : "[KALDI]", monoton_hata);
            if (ok) gecti = gecti + 1; else hata = hata + 1;
            ok = asimetri_max <= 2;
            $display("%s 6. Simetri: |out(2048+m)| ile |out(2048-m)| farki en fazla %0d (sinir 2)", ok ? "[GECTI]" : "[KALDI]", asimetri_max);
            if (ok) gecti = gecti + 1; else hata = hata + 1;
            if (hata == 0) $display("SONUC: TUM TESTLER GECTI (%0d test)", gecti);
            else           $display("SONUC: %0d HATA", hata);
            bitti <= 1'b1;
`ifndef CXXRTL
            $finish;
`endif
        end
    end

    initial bitti = 1'b0;

endmodule
