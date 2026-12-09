// =============================================================================
// tb_lamba_kontrol.v  —  lamba_kontrol için kendi kendini kontrol eden testbench
//
// CLK_HZ = 1000 verilir: 1 saat = 1 ms, ms tiki her saatte bir. Bu ölçekte mantık
// (eşikler, öncelikler, fren tutma, kenar sayıları) doğrulanır. Frekansların ve
// 500 ms fren süresinin gerçek 50 MHz'deki saat sayısı tb_top_50mhz'de ölçülür.
// Senaryo saatli bir adım makinesiyle yürür (gecikme yok), bu yüzden hem
// Icarus'ta hem Yosys/CXXRTL'de aynı şekilde çalışır.
//
// Not: sol_hiz / sag_hiz ölçülen teker hızı değil, motorlara giden hız komutudur.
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
    localparam SON    = 6'd38;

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
    reg [15:0] l0_ilk, sol_ilk;                // reset sonrası ilk yükselme (ms)
    reg        hep_ayni, f_a, f_b, f_c;
    reg        fren_once = 0, sag_once = 0;     // adım 36: reset anındaki fren ve sinyal

    // ---------------- Adım makinesi ----------------
    reg [5:0]  adim  = 6'd0;
    reg [15:0] say   = 16'd0;
    reg [7:0]  hata  = 8'd0;
    reg [7:0]  gecti = 8'd0;
    reg [7:0]  no    = 8'd0;
    reg        ok;

    // Her adımın süresi (ms). Süre dolunca kontrol yapılır, sonraki adıma geçilir.
    reg [15:0] sure;
    reg        kontrol;
    always @* begin
        kontrol = 1'b1;
        case (adim)
            6'd0:  sure = 16'd3;     // reset
            6'd1:  sure = 16'd2000;  // dur, bağlantı yok
            6'd2:  sure = 16'd1000;  // ileri
            6'd3:  sure = 16'd1000;  // sağa dönüş
            6'd4:  sure = 16'd1000;  // sola dönüş
            6'd5:  sure = 16'd1000;  // küçük fark: sinyal yok
            6'd6:  sure = 16'd1000;  // yerinde sağa dönüş
            6'd7:  sure = 16'd500;   // geri
            6'd8:  sure = 16'd1000;  // ileri (fren testine hazırlık)
            6'd9:  sure = 16'd400;   // yavaşlama: 400 ms sonra fren hâlâ yanık
            6'd10: sure = 16'd200;   // 600 ms: fren söndü
            6'd11: sure = 16'd300;   // hızlanma: fren yanmaz
            6'd12: sure = 16'd2000;  // bağlantı koptu: dörtlüler
            6'd13: sure = 16'd300;   // butonlarla sürüş
            6'd14, 6'd15, 6'd16, 6'd17, 6'd18: sure = 16'd1000;   // eşik sınırları
            6'd19, 6'd20: sure = 16'd1000;                        // geri giderken dönüş
            6'd21: begin sure = 16'd1000; kontrol = 1'b0; end     // sağa dönüş (hazırlık)
            6'd22: sure = 16'd400;                                // dönüşte yavaşlama
            6'd23: begin sure = 16'd1000; kontrol = 1'b0; end     // ileri (hazırlık)
            6'd24: sure = 16'd900;                                // süre dolmadan yeniden yavaşlama
            6'd25: sure = 16'd1500;                               // ani duruş
            6'd26: sure = 16'd1000;                               // kalkış, sabit hız
            6'd27: sure = 16'd700;                                // sıfırdan geçerek ters yön
            6'd28: begin sure = 16'd1000; kontrol = 1'b0; end     // ileri (hazırlık)
            6'd29: sure = 16'd700;                                // ani ters yön (bilgi)
            6'd30, 6'd31: sure = 16'd1000;                        // buton modunda geri + dönüş
            6'd32, 6'd33, 6'd34, 6'd35: sure = 16'd1000;          // mod 0'da hareket komutu (yalnız birim test)
            6'd36: begin sure = 16'd700; kontrol = 1'b0; end      // yavaşlama + sağ sinyal, sinyal yanınca reset
            6'd37: sure = 16'd3;                                  // çalışırken reset (fren tutarken, sinyal yanıkken)
            6'd38: sure = 16'd1200;                               // reset sonrası başlangıç
            default: sure = 16'd1;
        endcase
    end

    always @(posedge clk) begin
        sol_d <= sol_s; sag_d <= sag_s; l0_d <= led[0]; l1_d <= led[1];

        if (say == 16'd0) begin
            // ---- adım başı: girişleri ver, ölçümleri sıfırla ----
            sol_kenar <= 0; sag_kenar <= 0; l0_kenar <= 0; l1_kenar <= 0;
            l0_ilk <= 0; sol_ilk <= 0; f_a <= 0; f_b <= 0; f_c <= 0;
            hep_ayni  <= 1'b1;
            case (adim)
                6'd0:  begin rst <= 1; sol_hiz <= 0;     sag_hiz <= 0;     baglanti_var <= 0; mod <= 2'd0; end
                6'd1:  begin rst <= 0; sol_hiz <= 0;     sag_hiz <= 0;     baglanti_var <= 0; mod <= 2'd0; end
                6'd2:  begin           sol_hiz <= 1000;  sag_hiz <= 1000;  baglanti_var <= 1; mod <= 2'd2; end
                6'd3:  begin           sol_hiz <= 1000;  sag_hiz <= 500;   end
                6'd4:  begin           sol_hiz <= 500;   sag_hiz <= 1000;  end
                6'd5:  begin           sol_hiz <= 1000;  sag_hiz <= 900;   end
                6'd6:  begin           sol_hiz <= 750;   sag_hiz <= -750;  end
                6'd7:  begin           sol_hiz <= -800;  sag_hiz <= -800;  end
                6'd8:  begin           sol_hiz <= 1000;  sag_hiz <= 1000;  end
                6'd9:  begin           sol_hiz <= 600;   sag_hiz <= 600;   end
                6'd10: begin end
                6'd11: begin           sol_hiz <= 1000;  sag_hiz <= 1000;  end
                6'd12: begin           sol_hiz <= 0;     sag_hiz <= 0;     baglanti_var <= 0; mod <= 2'd0; end
                6'd13: begin           sol_hiz <= 750;   sag_hiz <= 750;   baglanti_var <= 0; mod <= 2'd1; end
                6'd14: begin           sol_hiz <= 1000;  sag_hiz <= 801;   baglanti_var <= 1; mod <= 2'd2; end   // fark 199
                6'd15: begin           sol_hiz <= 1000;  sag_hiz <= 800;   end                                    // fark 200
                6'd16: begin           sol_hiz <= 1000;  sag_hiz <= 799;   end                                    // fark 201
                6'd17: begin           sol_hiz <= 800;   sag_hiz <= 1000;  end                                    // sol, fark 200
                6'd18: begin           sol_hiz <= 799;   sag_hiz <= 1000;  end                                    // sol, fark 201
                6'd19: begin           sol_hiz <= -250;  sag_hiz <= -750;  end
                6'd20: begin           sol_hiz <= -750;  sag_hiz <= -250;  end
                6'd21: begin           sol_hiz <= 1000;  sag_hiz <= 500;   end
                6'd22: begin           sol_hiz <= 600;   sag_hiz <= 300;   end
                6'd23: begin           sol_hiz <= 1000;  sag_hiz <= 1000;  end
                6'd24: begin           sol_hiz <= 800;   sag_hiz <= 800;   end
                6'd25: begin           sol_hiz <= 0;     sag_hiz <= 0;     end
                6'd26: begin           sol_hiz <= 600;   sag_hiz <= 600;   end
                6'd27: begin           sol_hiz <= 0;     sag_hiz <= 0;     end
                6'd28: begin           sol_hiz <= 600;   sag_hiz <= 600;   end
                6'd29: begin           sol_hiz <= -600;  sag_hiz <= -600;  end
                6'd30: begin           sol_hiz <= -250;  sag_hiz <= -750;  baglanti_var <= 0; mod <= 2'd1; end
                6'd31: begin           sol_hiz <= -750;  sag_hiz <= -250;  end
                6'd32: begin           sol_hiz <= 500;   sag_hiz <= 1000;  mod <= 2'd0; end
                6'd33: begin           sol_hiz <= -800;  sag_hiz <= -800;  end
                6'd34: begin           sol_hiz <= -250;  sag_hiz <= -750;  end
                6'd35: begin           sol_hiz <= -750;  sag_hiz <= -250;  end
                6'd36: begin           sol_hiz <= 500;   sag_hiz <= 100;   baglanti_var <= 1; mod <= 2'd2; end
                6'd37: begin rst <= 1; end
                6'd38: begin rst <= 0; sol_hiz <= 0;     sag_hiz <= 0;     baglanti_var <= 0; mod <= 2'd0; end
                default: ;
            endcase
            say <= 16'd1;
        end else begin
            // ---- pencere boyunca ölç ----
            if (sol_s & ~sol_d) begin sol_kenar <= sol_kenar + 1; if (sol_kenar == 0) sol_ilk <= say; end
            if (sag_s & ~sag_d)   sag_kenar <= sag_kenar + 1;
            if (led[0] & ~l0_d) begin l0_kenar <= l0_kenar + 1; if (l0_kenar == 0) l0_ilk <= say; end
            if (led[1] & ~l1_d)   l1_kenar  <= l1_kenar + 1;
            if (say > 16'd3 && sol_s != sag_s) hep_ayni <= 1'b0;
            if (adim == 6'd22 && sag_s) f_c <= 1'b1;                // sağ sinyal pencerede yandı

            // adım içi örnekler
            if (adim == 6'd24 && say == 16'd300) begin sol_hiz <= 600; sag_hiz <= 600; end   // ikinci yavaşlama
            if (adim == 6'd24 && say == 16'd750) f_a <= fren;      // 2. yavaşlamadan 450 ms sonra
            if (adim == 6'd24 && say == 16'd850) f_b <= fren;      // 550 ms sonra
            if (adim == 6'd27 && say == 16'd50)  begin sol_hiz <= -600; sag_hiz <= -600; end  // 50 ms durup geri
            if (adim == 6'd27 && say == 16'd350) f_a <= fren;
            if (adim == 6'd27 && say == 16'd600) f_b <= fren;
            if (adim == 6'd29 && say == 16'd5)   f_a <= fren;
            if (adim == 6'd29 && say == 16'd300) f_b <= fren;
            // adım 36: yavaşlama fren tutmayı başlattı; sağ sinyal yandığı an reset'e geç
            if (adim == 6'd36 && say > 16'd5 && sag_s && !f_c) begin f_c <= 1'b1; f_a <= fren; fren_once <= fren; sag_once <= sag_s; end   // bir sonraki saatte adım biter

            if (say == sure || (adim == 6'd36 && f_c)) begin
                // ---- adım sonu: kontrol ----
                case (adim)
                    6'd0:  ok = (led == 4'd0) && !sol_s && !sag_s && !fren && !geri && !far;
                    6'd1:  ok = fren && !far && !geri && led[2] == 0 && led[3] == 0
                                && hep_ayni && sol_kenar >= 2 && sol_kenar <= 4
                                && l0_kenar >= 1 && l0_kenar <= 3
                                && l1_kenar >= 7 && l1_kenar <= 9;
                    6'd2:  ok = far && !fren && !geri && sol_kenar == 0 && sag_kenar == 0
                                && led[1] && led[2] && led[3];
                    6'd3:  ok = sag_kenar >= 1 && sol_kenar == 0 && !geri;
                    6'd4:  ok = sol_kenar >= 1 && sag_kenar == 0 && !geri;
                    6'd5:  ok = sol_kenar == 0 && sag_kenar == 0;
                    6'd6:  ok = sag_kenar >= 1 && sol_kenar == 0 && !geri;
                    6'd7:  ok = geri && !fren && sol_kenar == 0 && sag_kenar == 0 && led[3];
                    6'd8:  ok = !fren && !geri;
                    6'd9:  ok = fren;
                    6'd10: ok = !fren;
                    6'd11: ok = !fren;
                    6'd12: ok = fren && !far && !led[2] && !led[3] && hep_ayni
                                && sol_kenar >= 2 && l1_kenar >= 7 && l1_kenar <= 9;
                    6'd13: ok = far && !led[2] && led[3] && !fren && sol_kenar == 0 && sag_kenar == 0;
                    6'd14: ok = sag_kenar == 0 && sol_kenar == 0;
                    6'd15: ok = sag_kenar == 0 && sol_kenar == 0;
                    6'd16: ok = sag_kenar >= 1 && sol_kenar == 0;
                    6'd17: ok = sol_kenar == 0 && sag_kenar == 0;
                    6'd18: ok = sol_kenar >= 1 && sag_kenar == 0;
                    6'd19: ok = geri && sag_kenar >= 1 && sol_kenar == 0;
                    6'd20: ok = geri && sol_kenar >= 1 && sag_kenar == 0;
                    6'd22: ok = fren && f_c && sol_kenar == 0;
                    6'd24: ok = f_a && !f_b;
                    6'd25: ok = fren && led[3] == 0;
                    6'd26: ok = !fren && led[3];
                    6'd27: ok = f_a && !f_b && geri;
                    6'd29: ok = 1'b1;                                        // bilgi amaçlı
                    6'd30: ok = geri && sag_kenar >= 1 && sol_kenar == 0 && far && !led[2];
                    6'd31: ok = geri && sol_kenar >= 1 && sag_kenar == 0;
                    6'd32: ok = hep_ayni && sol_kenar >= 1 && !geri && !far;
                    6'd33, 6'd34, 6'd35: ok = hep_ayni && sol_kenar >= 1 && geri && !far;
                    6'd37: ok = fren_once && sag_once && (led == 4'd0) && !sol_s && !sag_s && !fren && !geri && !far;
                    6'd38: ok = l0_ilk == 16'd502 && sol_ilk == 16'd335 && hep_ayni && fren;   // 500/333 ms + reset bırakma + çıkış yazmacı
                    default: ok = 1'b1;
                endcase

                if (kontrol && adim != 6'd29) no = no + 1;
                case (adim)
                    6'd0:  $display("%s %2d. Reset: tum cikislar 0",                         ok ? "[GECTI]" : "[KALDI]", no);
                    6'd1:  $display("%s %2d. Dur, baglanti yok: fren, dortluler birlikte (%0d kenar), LED1 1 Hz (%0d), LED2 4 Hz (%0d)",
                                    ok ? "[GECTI]" : "[KALDI]", no, sol_kenar, l0_kenar, l1_kenar);
                    6'd2:  $display("%s %2d. Ileri, kumandayla: far, LED2-3-4 yanik, sinyal yok", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd3:  $display("%s %2d. Saga donus (1000/500): sag sinyal (%0d kenar)",  ok ? "[GECTI]" : "[KALDI]", no, sag_kenar);
                    6'd4:  $display("%s %2d. Sola donus (500/1000): sol sinyal (%0d kenar)",  ok ? "[GECTI]" : "[KALDI]", no, sol_kenar);
                    6'd5:  $display("%s %2d. Kucuk fark (1000/900 < DONUS_ESIK): sinyal yok", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd6:  $display("%s %2d. Yerinde saga donus (750/-750): sag sinyal, geri vites yok", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd7:  $display("%s %2d. Geri (-800/-800): geri vites, LED4",            ok ? "[GECTI]" : "[KALDI]", no);
                    6'd8:  $display("%s %2d. Ileri 1000/1000: fren yok",                       ok ? "[GECTI]" : "[KALDI]", no);
                    6'd9:  $display("%s %2d. Yavaslama 1000 -> 600: 400 ms sonra fren yanik", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd10: $display("%s %2d. Yavaslamadan 600 ms sonra fren sondu",           ok ? "[GECTI]" : "[KALDI]", no);
                    6'd11: $display("%s %2d. Hizlanma 600 -> 1000: fren yanmaz",              ok ? "[GECTI]" : "[KALDI]", no);
                    6'd12: $display("%s %2d. Baglanti koptu: dortluler, fren, LED2 4 Hz (%0d)", ok ? "[GECTI]" : "[KALDI]", no, l1_kenar);
                    6'd13: $display("%s %2d. Butonlarla surus (mod 1): far, LED3 sonuk",      ok ? "[GECTI]" : "[KALDI]", no);
                    6'd14: $display("%s %2d. Esik alti: 1000/801 (fark 199): sinyal yok",     ok ? "[GECTI]" : "[KALDI]", no);
                    6'd15: $display("%s %2d. Esige esit: 1000/800 (fark 200): sinyal yok (kosul fark > 200)", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd16: $display("%s %2d. Esik ustu: 1000/799 (fark 201): sag sinyal (%0d kenar)", ok ? "[GECTI]" : "[KALDI]", no, sag_kenar);
                    6'd17: $display("%s %2d. Sol esige esit: 800/1000: sinyal yok",           ok ? "[GECTI]" : "[KALDI]", no);
                    6'd18: $display("%s %2d. Sol esik ustu: 799/1000: sol sinyal (%0d kenar)", ok ? "[GECTI]" : "[KALDI]", no, sol_kenar);
                    6'd19: $display("%s %2d. Geri giderken saga (-250/-750): geri vites ve sag sinyal birlikte", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd20: $display("%s %2d. Geri giderken sola (-750/-250): geri vites ve sol sinyal birlikte", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd22: $display("%s %2d. Saga donerken yavaslama (1000/500 -> 600/300): fren ve sag sinyal birlikte", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd24: $display("%s %2d. Fren suresi dolmadan yeniden yavaslama: sure uzadi (450 ms'de %b, 550 ms'de %b)", ok ? "[GECTI]" : "[KALDI]", no, f_a, f_b);
                    6'd25: $display("%s %2d. Ani durus (800 -> 0): fren yanik, LED4 sonuk (hareket komutu yok)", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd26: $display("%s %2d. Kalkis ve sabit hiz (0 -> 600): fren yok, LED4 yanik", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd27: $display("%s %2d. Sifirdan gecerek ters yon (600 -> 0 -> -600): fren 350 ms'de %b, 600 ms'de %b; geri vites", ok ? "[GECTI]" : "[KALDI]", no, f_a, f_b);
                    6'd29: $display("[BILGI]     Ani ters yon (600 -> -600, ayni buyukluk): fren 5 ms'de %b, 300 ms'de %b (buyukluk azalmadigi icin fren tetiklenmez; bilinen sinir)", f_a, f_b);
                    6'd30: $display("%s %2d. Butonla geri + saga (mod 1, -250/-750): geri vites ve sag sinyal, far", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd31: $display("%s %2d. Butonla geri + sola (mod 1, -750/-250): geri vites ve sol sinyal", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd32: $display("%s %2d. mod 0 iken sola donus komutu (500/1000): dortluler oncelikli, iki sinyal birlikte", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd33: $display("%s %2d. mod 0 iken duz geri komutu: dortluler ve geri vites", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd34: $display("%s %2d. mod 0 iken geri + saga komutu: dortluler ve geri vites", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd35: $display("%s %2d. mod 0 iken geri + sola komutu: dortluler ve geri vites", ok ? "[GECTI]" : "[KALDI]", no);
                    6'd37: $display("%s %2d. Fren tutarken ve sag sinyal yanikken reset (reset aninda fren %b, sag sinyal %b): tum lambalar ve LED'ler 0", ok ? "[GECTI]" : "[KALDI]", no, fren_once, sag_once);
                    6'd38: $display("%s %2d. Reset sonrasi: LED1 ilk %0d. saatte yandi (500 ms + 2), dortluler %0d. saatte (333 ms + 2), fren yanik", ok ? "[GECTI]" : "[KALDI]", no, l0_ilk, sol_ilk);
                    default: ;
                endcase

                if (kontrol && adim != 6'd29) begin
                    if (ok) gecti = gecti + 1; else hata = hata + 1;
                end

                if (adim == SON) begin
                    if (hata == 0) $display("SONUC: TUM TESTLER GECTI (%0d test)", gecti);
                    else           $display("SONUC: %0d HATA", hata);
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
