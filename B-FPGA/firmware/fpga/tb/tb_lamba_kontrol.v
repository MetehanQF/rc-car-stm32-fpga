// =============================================================================
// tb_lamba_kontrol.v  —  lamba_kontrol için kendi kendini kontrol eden testbench
//
// CLK_HZ = 1000 verilir: 1 saat = 1 ms, testin tamamı ~13 000 saat.
// Senaryo saatli bir adım makinesiyle yürür (gecikme yok), bu yüzden hem
// Icarus'ta hem Yosys/CXXRTL'de aynı şekilde çalışır.
//
// Icarus:  sh sim/calistir.sh
// CXXRTL:  read_verilog -DCXXRTL ... (clk dışarıdan sürülür, bitti=1'de durulur)
// =============================================================================
`timescale 1ns/1ps

module tb_lamba_kontrol
`ifdef CXXRTL
    (input wire clk, output reg bitti);
`else
    ;
    reg clk = 1'b0;
    reg bitti;
    always #10 clk = ~clk;
`endif

    localparam CLK_HZ = 1000;

    reg               rst;
    reg signed [15:0] sol_hiz, sag_hiz;
    reg               baglanti_var;
    reg        [1:0]  mod;

    wire [3:0] led;
    wire       sol_s, sag_s, fren, geri, far;

    lamba_kontrol #(
        .CLK_HZ(CLK_HZ), .DONUS_ESIK(200), .FREN_TUT_MS(500)
    ) dut (
        .clk(clk), .rst(rst),
        .sol_hiz(sol_hiz), .sag_hiz(sag_hiz),
        .baglanti_var(baglanti_var), .mod(mod),
        .led(led),
        .lamba_sol_sinyal(sol_s), .lamba_sag_sinyal(sag_s),
        .lamba_fren(fren), .lamba_geri(geri), .lamba_far(far)
    );

    // ---------------- Pencere ölçümleri ----------------
    // Her adımda sayılır: yükselen kenar sayısı, iki sinyal hep aynı mıydı
    reg        sol_d, sag_d, l0_d, l1_d;
    reg [15:0] sol_kenar, sag_kenar, l0_kenar, l1_kenar;
    reg        hep_ayni;

    // ---------------- Adım makinesi ----------------
    reg [4:0]  adim  = 5'd0;
    reg [15:0] say   = 16'd0;
    reg [7:0]  hata  = 8'd0;
    reg [7:0]  gecti = 8'd0;
    reg        ok;

    // Her adımın süresi (ms). Süre dolunca kontrol yapılır, sonraki adıma geçilir.
    reg [15:0] sure;
    always @* begin
        case (adim)
            5'd0:  sure = 16'd3;     // reset
            5'd1:  sure = 16'd2000;  // dur, bağlantı yok
            5'd2:  sure = 16'd1000;  // ileri
            5'd3:  sure = 16'd1000;  // sağa dönüş
            5'd4:  sure = 16'd1000;  // sola dönüş
            5'd5:  sure = 16'd1000;  // küçük fark: sinyal yok
            5'd6:  sure = 16'd1000;  // yerinde sağa dönüş
            5'd7:  sure = 16'd500;   // geri
            5'd8:  sure = 16'd1000;  // ileri (fren testine hazırlık)
            5'd9:  sure = 16'd400;   // yavaşlama: 400 ms sonra fren hâlâ yanık
            5'd10: sure = 16'd200;   // 600 ms: fren söndü
            5'd11: sure = 16'd300;   // hızlanma: fren yanmaz
            5'd12: sure = 16'd2000;  // bağlantı koptu: dörtlüler
            5'd13: sure = 16'd300;   // butonlarla sürüş
            default: sure = 16'd1;
        endcase
    end

    always @(posedge clk) begin
        sol_d <= sol_s; sag_d <= sag_s; l0_d <= led[0]; l1_d <= led[1];

        if (say == 16'd0) begin
            // ---- adım başı: girişleri ver, ölçümleri sıfırla ----
            sol_kenar <= 0; sag_kenar <= 0; l0_kenar <= 0; l1_kenar <= 0;
            hep_ayni  <= 1'b1;
            case (adim)
                5'd0:  begin rst <= 1; sol_hiz <= 0;     sag_hiz <= 0;     baglanti_var <= 0; mod <= 2'd0; end
                5'd1:  begin rst <= 0; sol_hiz <= 0;     sag_hiz <= 0;     baglanti_var <= 0; mod <= 2'd0; end
                5'd2:  begin           sol_hiz <= 1000;  sag_hiz <= 1000;  baglanti_var <= 1; mod <= 2'd2; end
                5'd3:  begin           sol_hiz <= 1000;  sag_hiz <= 500;   end
                5'd4:  begin           sol_hiz <= 500;   sag_hiz <= 1000;  end
                5'd5:  begin           sol_hiz <= 1000;  sag_hiz <= 900;   end
                5'd6:  begin           sol_hiz <= 750;   sag_hiz <= -750;  end
                5'd7:  begin           sol_hiz <= -800;  sag_hiz <= -800;  end
                5'd8:  begin           sol_hiz <= 1000;  sag_hiz <= 1000;  end
                5'd9:  begin           sol_hiz <= 600;   sag_hiz <= 600;   end
                5'd10: begin end
                5'd11: begin           sol_hiz <= 1000;  sag_hiz <= 1000;  end
                5'd12: begin           sol_hiz <= 0;     sag_hiz <= 0;     baglanti_var <= 0; mod <= 2'd0; end
                5'd13: begin           sol_hiz <= 750;   sag_hiz <= 750;   baglanti_var <= 0; mod <= 2'd1; end
                default: ;
            endcase
            say <= 16'd1;
        end else begin
            // ---- pencere boyunca ölç ----
            if (sol_s & ~sol_d)   sol_kenar <= sol_kenar + 1;
            if (sag_s & ~sag_d)   sag_kenar <= sag_kenar + 1;
            if (led[0] & ~l0_d)   l0_kenar  <= l0_kenar + 1;
            if (led[1] & ~l1_d)   l1_kenar  <= l1_kenar + 1;
            if (say > 16'd3 && sol_s != sag_s) hep_ayni <= 1'b0;

            if (say == sure) begin
                // ---- adım sonu: kontrol ----
                case (adim)
                    5'd0:  ok = (led == 4'd0) && !sol_s && !sag_s && !fren && !geri && !far;
                    5'd1:  ok = fren && !far && !geri && led[2] == 0 && led[3] == 0
                                && hep_ayni && sol_kenar >= 2 && sol_kenar <= 4
                                && l0_kenar >= 1 && l0_kenar <= 3
                                && l1_kenar >= 7 && l1_kenar <= 9;
                    5'd2:  ok = far && !fren && !geri && sol_kenar == 0 && sag_kenar == 0
                                && led[1] && led[2] && led[3];
                    5'd3:  ok = sag_kenar >= 1 && sol_kenar == 0 && !geri;
                    5'd4:  ok = sol_kenar >= 1 && sag_kenar == 0 && !geri;
                    5'd5:  ok = sol_kenar == 0 && sag_kenar == 0;
                    5'd6:  ok = sag_kenar >= 1 && sol_kenar == 0 && !geri;
                    5'd7:  ok = geri && !fren && sol_kenar == 0 && sag_kenar == 0 && led[3];
                    5'd8:  ok = !fren && !geri;
                    5'd9:  ok = fren;
                    5'd10: ok = !fren;
                    5'd11: ok = !fren;
                    5'd12: ok = fren && !far && !led[2] && !led[3] && hep_ayni
                                && sol_kenar >= 2 && l1_kenar >= 7 && l1_kenar <= 9;
                    5'd13: ok = far && !led[2] && led[3] && !fren && sol_kenar == 0 && sag_kenar == 0;
                    default: ok = 1'b1;
                endcase

                case (adim)
                    5'd0:  $display("%s  0. Reset: tum cikislar 0",                         ok ? "[GECTI]" : "[KALDI]");
                    5'd1:  $display("%s  1. Dur, baglanti yok: fren, dortluler birlikte (%0d kenar), LED1 1 Hz (%0d), LED2 4 Hz (%0d)",
                                    ok ? "[GECTI]" : "[KALDI]", sol_kenar, l0_kenar, l1_kenar);
                    5'd2:  $display("%s  2. Ileri, kumandayla: far, LED2-3-4 yanik, sinyal yok", ok ? "[GECTI]" : "[KALDI]");
                    5'd3:  $display("%s  3. Saga donus (1000/500): sag sinyal (%0d kenar)",  ok ? "[GECTI]" : "[KALDI]", sag_kenar);
                    5'd4:  $display("%s  4. Sola donus (500/1000): sol sinyal (%0d kenar)",  ok ? "[GECTI]" : "[KALDI]", sol_kenar);
                    5'd5:  $display("%s  5. Kucuk fark (1000/900 < DONUS_ESIK): sinyal yok", ok ? "[GECTI]" : "[KALDI]");
                    5'd6:  $display("%s  6. Yerinde saga donus (750/-750): sag sinyal, geri vites yok", ok ? "[GECTI]" : "[KALDI]");
                    5'd7:  $display("%s  7. Geri (-800/-800): geri vites, LED4",            ok ? "[GECTI]" : "[KALDI]");
                    5'd8:  $display("%s  8. Ileri 1000/1000: fren yok",                       ok ? "[GECTI]" : "[KALDI]");
                    5'd9:  $display("%s  9. Yavaslama 1000 -> 600: 400 ms sonra fren yanik", ok ? "[GECTI]" : "[KALDI]");
                    5'd10: $display("%s 10. Yavaslamadan 600 ms sonra fren sondu",           ok ? "[GECTI]" : "[KALDI]");
                    5'd11: $display("%s 11. Hizlanma 600 -> 1000: fren yanmaz",              ok ? "[GECTI]" : "[KALDI]");
                    5'd12: $display("%s 12. Baglanti koptu: dortluler, fren, LED2 4 Hz (%0d)", ok ? "[GECTI]" : "[KALDI]", l1_kenar);
                    5'd13: $display("%s 13. Butonlarla surus (mod 1): far, LED3 sonuk",      ok ? "[GECTI]" : "[KALDI]");
                    default: ;
                endcase

                if (ok) gecti <= gecti + 1; else hata <= hata + 1;

                if (adim == 5'd13) begin
                    if (hata == 0 && ok) $display("SONUC: TUM TESTLER GECTI (%0d test)", gecti + 1);
                    else                 $display("SONUC: %0d HATA", hata + !ok);
                    bitti <= 1'b1;
`ifndef CXXRTL
                    $finish;
`endif
                end
                adim <= adim + 1;
                say  <= 16'd0;
            end else
                say <= say + 16'd1;
        end
    end

    initial bitti = 1'b0;

endmodule
