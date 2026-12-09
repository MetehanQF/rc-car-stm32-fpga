// =============================================================================
// tb_top.v — TÜM SİSTEM testbench'i: top (Kişi 1 + 2 + 3 + 4 birlikte).
//
// Butonlara basılır, ESP32 yerine tb_uart_verici telefon satırları gönderir,
// dört PWM çıkışında görev oranı ölçülür (yüksek kalma / pencere × 2500),
// lambalar, kart LED'leri ve buzzer okunur.
// CLK_HZ = 1 152 000 (UART'ta bit başına 10 saat), POR_BIT = 6. Bütün süreler
// (20 ms debounce, 300 ms bekçi, 2 ms ölü zaman, 0,5 s fren) buna göre ölçeklenir.
// PWM periyodu yine 2500 saattir; bu saatte PWM frekansı 1 152 000 / 2500 =
// 460,8 Hz olur (kartta 50 MHz / 2500 = 20 kHz). Gerçek parametreli sistem testi
// tb_top_50mhz'dedir.
//
// Sürekli denetimler her motor için AYRI tutulur (v2.0'da iki motor tek bir
// min_bosluk yazmacını paylaşıyordu; aynı saatte yön değiştirdiklerinde biri
// diğerinin ölçümünü örtebiliyordu).
// =============================================================================
`timescale 1ns/1ps

module tb_top
`ifdef CXXRTL
    (input wire clk, output reg bitti);
`else
    ;
    reg clk = 1'b0;
    reg bitti;
    always #10 clk = ~clk;
`endif

    localparam CLK_HZ = 1_152_000;
    localparam MS     = CLK_HZ / 1000;          // 1152 saat
    localparam OLU    = CLK_HZ / 500;           // 2 ms ölü zaman
    localparam PER    = 2500;                   // PWM periyodu (saat)
    localparam TOL    = 5;                      // görev oranı toleransı (2500 üzerinden)
    localparam SON    = 7'd96;

    // ---------------- Butonlar (1 = basılı) ----------------
    reg b_il = 0, b_ge = 0, b_so = 0, b_sa = 0, b_e1 = 0, b_e2 = 0;

    // ---------------- ESP32 yerine UART verici ----------------
    reg            basla = 0;
    reg [8*16-1:0] satir = 0;
    reg [4:0]      tel_bozuk = 0;
    wire           uart, mesgul;
    tb_uart_verici #(.BIT(10)) esp (.clk(clk), .basla(basla), .satir(satir),
                                    .bozuk_no(tel_bozuk), .tx(uart), .mesgul(mesgul));

    // ---------------- Test edilen tasarım ----------------
    wire sol_r, sol_l, sag_r, sag_l;
    wire l_sol, l_sag, l_fren, l_geri, l_far, buzzer;
    wire [3:0] led;

    top #(.CLK_HZ(CLK_HZ), .POR_BIT(6)) dut (
        .clk_50(clk),
        .btn_ileri_n(!b_il), .btn_geri_n(!b_ge), .btn_sol_n(!b_so), .btn_sag_n(!b_sa),
        .btn_ek1_n(!b_e1), .btn_ek2_n(!b_e2),
        .uart_rx(uart),
        .sol_rpwm(sol_r), .sol_lpwm(sol_l), .sag_rpwm(sag_r), .sag_lpwm(sag_l),
        .lamba_sol_sinyal(l_sol), .lamba_sag_sinyal(l_sag), .lamba_fren(l_fren),
        .lamba_geri(l_geri), .lamba_far(l_far), .led(led), .buzzer(buzzer));

    // ---------------- Adım tablosu ----------------
    // her adım: süre (ms), basılı butonlar, telefon açık mı + gönderdiği satır, ölçüm
    reg [6:0]  adim = 0;
    reg [31:0] say  = 0;
    reg [31:0] sure_ms;
    reg [5:0]  btn;                 // {il, ge, so, sa, e1, e2}
    reg        tel_ac, olc;
    reg [2:0]  kod;                 // telefonun gönderdiği satır
    reg [4:0]  bozuk_adim;
    always @* begin
        btn = 6'b000000; tel_ac = 0; kod = 0; olc = 0; sure_ms = 100; bozuk_adim = 0;
        case (adim)
            7'd0:  sure_ms = 200;                                    // açılış
            7'd1:  begin sure_ms = 1000; olc = 1; end                // boşta
            7'd2:  btn = 6'b100000;                                  // İLERİ
            7'd3:  begin btn = 6'b100000; olc = 1; end
            7'd4:  ;                                                 // bırak
            7'd5:  begin sure_ms = 50; olc = 1; end
            7'd6:  btn = 6'b000100;                                  // SAĞ
            7'd7:  begin btn = 6'b000100; sure_ms = 700; olc = 1; end
            7'd8:  begin tel_ac = 1; kod = 1; sure_ms = 400; end     // telefon: tam ileri
            7'd9:  begin tel_ac = 1; kod = 1; sure_ms = 200; olc = 1; end
            7'd10: begin tel_ac = 1; kod = 2; sure_ms = 300; end     // tam geri
            7'd11: begin tel_ac = 1; kod = 2; sure_ms = 200; olc = 1; end
            7'd12: begin tel_ac = 1; kod = 3; sure_ms = 300; end     // tam sağ
            7'd13: begin tel_ac = 1; kod = 3; sure_ms = 700; olc = 1; end
            7'd14: begin tel_ac = 1; kod = 1; sure_ms = 200; end     // ileri + GERİ butonu
            7'd15: begin tel_ac = 1; kod = 1; btn = 6'b010000; end
            7'd16: begin tel_ac = 1; kod = 1; btn = 6'b010000; sure_ms = 200; olc = 1; end
            7'd17: sure_ms = 350;                                    // telefon sustu
            7'd18: begin sure_ms = 300; olc = 1; end
            7'd19: begin btn = 6'b000010; sure_ms = 40; end          // EK1 korna
            7'd20: sure_ms = 40;
            // EK2 kademe 1, 2, 3: (bas 40, bırak 40, İLERİ 100, İLERİ ölç 100, bırak 50)
            7'd21, 7'd26, 7'd31: begin btn = 6'b000001; sure_ms = 40; end
            7'd22, 7'd27, 7'd32: sure_ms = 40;
            7'd23, 7'd28, 7'd33: btn = 6'b100000;
            7'd24, 7'd29, 7'd34: begin btn = 6'b100000; olc = 1; end
            7'd25, 7'd30, 7'd35: sure_ms = 50;
            7'd36: begin tel_ac = 1; kod = 4; sure_ms = 300; end     // kademe 3, ileri+sağ
            7'd37: begin tel_ac = 1; kod = 4; sure_ms = 200; olc = 1; end
            7'd38: sure_ms = 400;
            7'd39: begin btn = 6'b000001; sure_ms = 40; end          // EK2 4. basış
            7'd40: sure_ms = 40;
            7'd41: btn = 6'b100000;
            7'd42: begin btn = 6'b100000; olc = 1; end
            // ---- v2.1 ile eklenen senaryolar (kademe 0) ----
            7'd43: sure_ms = 50;
            7'd44: begin tel_ac = 1; kod = 1; sure_ms = 300; end     // telefon tam ileri
            7'd45: begin tel_ac = 1; kod = 1; btn = 6'b110000; sure_ms = 50; end   // + İLERİ + GERİ
            7'd46: begin tel_ac = 1; kod = 1; btn = 6'b110000; sure_ms = 200; olc = 1; end
            7'd47: begin tel_ac = 1; kod = 1; end                    // bırak: telefon geri gelsin
            7'd48: begin tel_ac = 1; kod = 1; sure_ms = 200; olc = 1; end
            7'd49: begin tel_ac = 1; kod = 1; btn = 6'b001100; sure_ms = 50; end   // + SOL + SAĞ
            7'd50: begin tel_ac = 1; kod = 1; btn = 6'b001100; sure_ms = 200; olc = 1; end
            7'd51: begin tel_ac = 1; kod = 1; end
            7'd52: begin tel_ac = 1; kod = 1; btn = 6'b111100; sure_ms = 50; end   // + dört yön
            7'd53: begin tel_ac = 1; kod = 1; btn = 6'b111100; sure_ms = 200; olc = 1; end
            7'd54: begin tel_ac = 1; kod = 1; end
            7'd55: begin tel_ac = 1; kod = 1; btn = 6'b110100; end                // İLERİ+GERİ+SAĞ
            7'd56: begin tel_ac = 1; kod = 1; btn = 6'b110100; sure_ms = 200; olc = 1; end
            7'd57: begin tel_ac = 1; kod = 1; end
            7'd58: begin tel_ac = 1; kod = 1; btn = 6'b111000; end                // İLERİ+GERİ+SOL
            7'd59: begin tel_ac = 1; kod = 1; btn = 6'b111000; sure_ms = 200; olc = 1; end
            7'd60: begin tel_ac = 1; kod = 1; btn = 6'b110000; end                // İLERİ+GERİ
            7'd61: begin tel_ac = 1; kod = 1; btn = 6'b100000; end                // GERİ bırakıldı
            7'd62: begin tel_ac = 1; kod = 1; btn = 6'b100000; sure_ms = 200; olc = 1; end
            7'd63: begin tel_ac = 1; kod = 1; end
            7'd64: begin tel_ac = 1; kod = 1; btn = 6'b000100; end                // telefon + SAĞ
            7'd65: begin tel_ac = 1; kod = 1; btn = 6'b000100; sure_ms = 200; olc = 1; end
            7'd66: begin tel_ac = 1; kod = 1; end                                 // SAĞ bırakıldı
            7'd67: begin tel_ac = 1; kod = 1; sure_ms = 200; olc = 1; end
            7'd68: begin tel_ac = 1; kod = 1; btn = 6'b000001; sure_ms = 40; end  // sürerken EK2
            7'd69: begin tel_ac = 1; kod = 1; sure_ms = 60; end
            7'd70: begin tel_ac = 1; kod = 1; sure_ms = 200; olc = 1; end
            7'd71, 7'd73: begin tel_ac = 1; kod = 1; btn = 6'b000001; sure_ms = 40; end
            7'd72: begin tel_ac = 1; kod = 1; sure_ms = 40; end
            7'd74: begin tel_ac = 1; kod = 1; sure_ms = 60; end
            7'd75: begin tel_ac = 1; kod = 1; sure_ms = 200; olc = 1; end         // kademe 3
            7'd76: begin tel_ac = 1; kod = 6; sure_ms = 300; end                  // ileri + hafif sağ
            7'd77: begin tel_ac = 1; kod = 6; sure_ms = 700; olc = 1; end
            7'd78: begin tel_ac = 1; kod = 6; btn = 6'b000001; sure_ms = 40; end  // EK2 -> kademe 0
            7'd79: begin tel_ac = 1; kod = 6; sure_ms = 60; end
            7'd80: begin tel_ac = 1; kod = 6; sure_ms = 700; olc = 1; end
            7'd81: begin tel_ac = 1; kod = 4; sure_ms = 300; end                  // + doyma
            7'd82: begin tel_ac = 1; kod = 4; sure_ms = 200; olc = 1; end
            7'd83: begin tel_ac = 1; kod = 5; sure_ms = 300; end                  // - doyma
            7'd84: begin tel_ac = 1; kod = 5; sure_ms = 200; olc = 1; end
            7'd85: begin tel_ac = 1; kod = 1; sure_ms = 300; end                  // iki motor ileri
            7'd86: begin tel_ac = 1; kod = 2; sure_ms = 300; end                  // ikisi aynı anda geri
            7'd87: begin tel_ac = 1; kod = 2; sure_ms = 200; olc = 1; end
            7'd88: begin tel_ac = 1; kod = 1; sure_ms = 300; end                  // yeniden ileri, yerleş
            7'd89: begin tel_ac = 1; kod = 1; btn = 6'b000011; sure_ms = 150; bozuk_adim = 5'd6; end  // korna+EK2+bozuk satır
            7'd90: begin tel_ac = 1; kod = 1; sure_ms = 200; olc = 1; end
            7'd91: begin tel_ac = 1; kod = 1; sure_ms = 3000; olc = 1; end        // uzun süre sabit giriş
            7'd92: sure_ms = 400;                                                 // telefon sustu
            7'd93: begin sure_ms = 700; olc = 1; end
            7'd94: begin btn = 6'b100000; sure_ms = 50; end                       // kopukken İLERİ
            7'd95: begin btn = 6'b100000; sure_ms = 200; olc = 1; end
            default: sure_ms = 50;
        endcase
    end
    wire [31:0] sure = sure_ms * MS;

    reg [8*16-1:0] kod_satir;
    always @* begin
        case (kod)
            3'd1:    kod_satir = "2048,4095\n";
            3'd2:    kod_satir = "2048,0\n";
            3'd3:    kod_satir = "4095,2048\n";
            3'd4:    kod_satir = "4095,4095\n";
            3'd5:    kod_satir = "4095,0\n";
            3'd6:    kod_satir = "2433,4095\n";
            default: kod_satir = "2048,2048\n";
        endcase
    end

    // ---------------- Telefon: açıkken her 100 ms'de bir satır ----------------
    reg [31:0] tel_say = 0;
    always @(posedge clk) begin
        basla <= 1'b0;
        if (adim == 7'd8 && say == 1) begin              // açılış boş satırı
            satir <= "\n"; basla <= 1'b1; tel_bozuk <= 0;
        end else if (!tel_ac)
            tel_say <= 0;
        else if (tel_say >= 100 * MS && !mesgul) begin
            satir <= kod_satir; basla <= 1'b1; tel_say <= 0; tel_bozuk <= bozuk_adim;
        end else
            tel_say <= tel_say + 1;
    end

    // ---------------- Sürekli gözlem: her motor için ayrı ----------------
    reg [31:0] zaman = 0;
    reg [31:0] cak0 = 0, cak1 = 0;              // çapraz çıkış (R ve L birlikte)
    reg [31:0] min0 = 32'hFFFF_FFFF, min1 = 32'hFFFF_FFFF;   // en kısa ters yön boşluğu
    reg [15:0] ydeg0 = 0, ydeg1 = 0;            // yön değişimi sayısı
    reg [31:0] dr0 = 0, dl0 = 0, dr1 = 0, dl1 = 0;           // darbe sayıları
    reg [31:0] sr0 = 0, sl0 = 0, sr1 = 0, sl1 = 0;           // son yüksek anı
    reg        vr0 = 0, vl0 = 0, vr1 = 0, vl1 = 0;           // o yönde darbe görüldü mü
    reg        r0d = 0, l0d = 0, r1d = 0, l1d = 0;
    // Ortak PWM sayacının bağımsız modeli (spesifikasyondan): açılış reset'i 2^6
    // saat, sonra 0..2499 serbest sayar. Periyot başında başlayan darbenin ilk
    // yüksek örneğinde model 1 (önceki görev oranı 0 ise 2) gösterir.
    reg [6:0]  tb_por = 0;
    reg [11:0] ref_sayac = 0;
    reg [31:0] orta = 0;                        // periyot ortasında başlayan darbe

    always @(posedge clk) begin
        zaman <= zaman + 1;
        r0d <= sol_r; l0d <= sol_l; r1d <= sag_r; l1d <= sag_l;
        if (sol_r && sol_l) cak0 <= cak0 + 1;
        if (sag_r && sag_l) cak1 <= cak1 + 1;
        if (!tb_por[6]) tb_por <= tb_por + 1;
        ref_sayac <= (!tb_por[6] || ref_sayac == PER - 1) ? 12'd0 : ref_sayac + 12'd1;
        // darbe başlangıcı: ortak PWM sayacına göre periyot başında olmalı
        if ((sol_r & ~r0d) | (sol_l & ~l0d) | (sag_r & ~r1d) | (sag_l & ~l1d))
            if (ref_sayac != 12'd1 && ref_sayac != 12'd2) orta <= orta + 1;
        // motor 0 (sol)
        if (sol_r & ~r0d) dr0 <= dr0 + 1;
        if (sol_l & ~l0d) dl0 <= dl0 + 1;
        if (sol_r) begin
            if (vl0 && (!vr0 || sl0 > sr0)) begin
                if (zaman - sl0 < min0) min0 <= zaman - sl0;
                ydeg0 <= ydeg0 + 1;
            end
            sr0 <= zaman; vr0 <= 1;
        end
        if (sol_l) begin
            if (vr0 && (!vl0 || sr0 > sl0)) begin
                if (zaman - sr0 < min0) min0 <= zaman - sr0;
                ydeg0 <= ydeg0 + 1;
            end
            sl0 <= zaman; vl0 <= 1;
        end
        // motor 1 (sağ)
        if (sag_r & ~r1d) dr1 <= dr1 + 1;
        if (sag_l & ~l1d) dl1 <= dl1 + 1;
        if (sag_r) begin
            if (vl1 && (!vr1 || sl1 > sr1)) begin
                if (zaman - sl1 < min1) min1 <= zaman - sl1;
                ydeg1 <= ydeg1 + 1;
            end
            sr1 <= zaman; vr1 <= 1;
        end
        if (sag_l) begin
            if (vr1 && (!vl1 || sr1 > sl1)) begin
                if (zaman - sr1 < min1) min1 <= zaman - sr1;
                ydeg1 <= ydeg1 + 1;
            end
            sl1 <= zaman; vl1 <= 1;
        end
    end

    // ---------------- Adım içi ölçümler ----------------
    reg [31:0] y_sr = 0, y_sl = 0, y_gr = 0, y_gl = 0;    // PWM yüksek kalma
    reg [31:0] pencere = 0;
    reg [15:0] k_sol = 0, k_sag = 0, k_led2 = 0, farkli = 0, degisim = 0;
    reg        d_sol = 0, d_sag = 0, d_led2 = 0, sag_yandi = 0, buz_yandi = 0;
    reg [7:0]  lamba_d = 0;
    wire [7:0] lamba = {l_sol, l_sag, l_fren, l_geri, l_far, led[3:1]};

    function integer gorev(input [31:0] yuksek, input [31:0] pen);
        reg [63:0] carpim;                       // 3 s'lik pencerede 32 bit taşar
        begin
            carpim = {32'd0, yuksek} * 64'd2500 + pen / 2;
            gorev  = carpim / pen;
        end
    endfunction
    function yakin(input integer a, input integer b);
        yakin = (a - b <= TOL) && (b - a <= TOL);
    endfunction

    integer g0, g1, g2, g3;
    reg [7:0] hata = 0, gecti = 0, no = 0;
    reg       ok, kontrol;

    always @(posedge clk) begin
        d_sol <= l_sol; d_sag <= l_sag; d_led2 <= led[1]; lamba_d <= lamba;
        if (say == 0) begin
            {b_il, b_ge, b_so, b_sa, b_e1, b_e2} <= btn;
            y_sr <= 0; y_sl <= 0; y_gr <= 0; y_gl <= 0; pencere <= 0;
            k_sol <= 0; k_sag <= 0; k_led2 <= 0; farkli <= 0; degisim <= 0;
            sag_yandi <= 0; buz_yandi <= 0;
            say <= 1;
        end else begin
            if (buzzer) buz_yandi <= 1;
            if (olc && say < sure) begin
                pencere <= pencere + 1;
                if (sol_r) y_sr <= y_sr + 1;
                if (sol_l) y_sl <= y_sl + 1;
                if (sag_r) y_gr <= y_gr + 1;
                if (sag_l) y_gl <= y_gl + 1;
                if (l_sol & ~d_sol) k_sol <= k_sol + 1;
                if (l_sag & ~d_sag) k_sag <= k_sag + 1;
                if (l_sag) sag_yandi <= 1;
                if (led[1] & ~d_led2) k_led2 <= k_led2 + 1;
                if (say > 3 && l_sol != l_sag) farkli <= farkli + 1;
                if (say > 3 && lamba != lamba_d) degisim <= degisim + 1;
            end

            if (say == sure) begin
                g0 = olc ? gorev(y_sr, pencere) : 0;
                g1 = olc ? gorev(y_sl, pencere) : 0;
                g2 = olc ? gorev(y_gr, pencere) : 0;
                g3 = olc ? gorev(y_gl, pencere) : 0;
                kontrol = 1; ok = 1;
                case (adim)
                    7'd1:  ok = g0 == 0 && g1 == 0 && g2 == 0 && g3 == 0 && l_fren && !l_far && k_sol >= 1 && farkli == 0;
                    7'd3:  ok = yakin(g0, 751) && yakin(g2, 751) && g1 == 0 && g3 == 0 && l_far && led[3] && !led[2];
                    7'd5:  ok = g0 + g1 + g2 + g3 == 0 && l_fren;
                    7'd7:  ok = yakin(g0, 511) && yakin(g3, 512) && g1 == 0 && g2 == 0 && k_sag >= 1 && k_sol == 0;
                    7'd9:  ok = yakin(g0, 751) && yakin(g2, 751) && led[1] && led[2];
                    7'd11: ok = yakin(g1, 752) && yakin(g3, 752) && g0 == 0 && g2 == 0 && l_geri;
                    7'd13: ok = yakin(g0, 751) && yakin(g3, 752) && k_sag >= 1;
                    7'd16: ok = yakin(g1, 752) && yakin(g3, 752) && !led[2];
                    7'd18: ok = g0 + g1 + g2 + g3 == 0 && !led[2] && k_led2 >= 1;
                    7'd19: ok = buzzer;
                    7'd20: ok = !buzzer;
                    7'd24: ok = yakin(g0, 1250) && yakin(g2, 1250);
                    7'd29: ok = yakin(g0, 1875) && yakin(g2, 1875);
                    7'd34: ok = yakin(g0, 2500) && yakin(g2, 2500);
                    7'd37: ok = yakin(g0, 2500) && g2 == 0 && g3 == 0;
                    7'd42: ok = yakin(g0, 751) && yakin(g2, 751);
                    7'd46: ok = g0 + g1 + g2 + g3 == 0 && !led[2] && l_far && l_fren;
                    7'd48: ok = yakin(g0, 751) && yakin(g2, 751) && led[2];
                    7'd50: ok = g0 + g1 + g2 + g3 == 0 && !led[2];
                    7'd53: ok = g0 + g1 + g2 + g3 == 0 && !led[2];
                    7'd56: ok = yakin(g0, 511) && yakin(g3, 512) && g1 == 0 && g2 == 0 && !led[2];
                    7'd59: ok = yakin(g1, 512) && yakin(g2, 511) && g0 == 0 && g3 == 0 && !led[2];
                    7'd62: ok = yakin(g0, 751) && yakin(g2, 751) && !led[2];
                    7'd65: ok = yakin(g0, 511) && yakin(g3, 512) && !led[2];
                    7'd67: ok = yakin(g0, 751) && yakin(g2, 751) && g3 == 0 && led[2];
                    7'd70: ok = yakin(g0, 1250) && yakin(g2, 1250) && led[2];
                    7'd75: ok = yakin(g0, 2500) && yakin(g2, 2500) && led[2];
                    7'd77: ok = yakin(g0, 2500) && yakin(g2, 2250) && sag_yandi;
                    7'd80: ok = yakin(g0, 751) && yakin(g2, 676) && !sag_yandi && k_sol == 0;
                    7'd82: ok = yakin(g0, 751) && g1 == 0 && g2 == 0 && g3 == 0;
                    7'd84: ok = g0 == 0 && g1 == 0 && g2 == 0 && yakin(g3, 752);
                    7'd87: ok = yakin(g1, 752) && yakin(g3, 752) && g0 == 0 && g2 == 0 && l_geri;
                    7'd89: ok = buz_yandi;
                    7'd90: ok = yakin(g0, 1250) && yakin(g2, 1250) && led[2] && k_led2 == 0 && !buzzer;
                    7'd91: ok = yakin(g0, 1250) && yakin(g2, 1250) && g1 == 0 && g3 == 0 && degisim == 0 && !l_fren;
                    7'd93: ok = g0 + g1 + g2 + g3 == 0 && !l_far && k_led2 >= 1 && farkli == 0 && k_sol >= 1;
                    7'd95: ok = yakin(g0, 1250) && yakin(g2, 1250) && l_far && !led[2];
                    default: kontrol = 0;
                endcase
                if (kontrol) begin
                    no = no + 1;
                    case (adim)
                        7'd1:  $display("%s %2d. Acilis, kaynak yok (1 s): motorlar 0, fren, dortluler birlikte (%0d kenar), far sonuk", ok ? "[GECTI]" : "[KALDI]", no, k_sol);
                        7'd3:  $display("%s %2d. ILERI butonu: sol R=%0d sag R=%0d (beklenen 751 = %%30), far, LED4", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd5:  $display("%s %2d. Buton birakildi: motorlar 0, fren", ok ? "[GECTI]" : "[KALDI]", no);
                        7'd7:  $display("%s %2d. SAG butonu: sol R=%0d sag L=%0d (yerinde donus, 511/512), sag sinyal %0d kenar", ok ? "[GECTI]" : "[KALDI]", no, g0, g3, k_sag);
                        7'd9:  $display("%s %2d. Telefon tam ileri: sol R=%0d sag R=%0d, LED2 (bagli) ve LED3 (telefon) yanik", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd11: $display("%s %2d. Telefon tam geri: sol L=%0d sag L=%0d (beklenen 752), geri vites lambasi", ok ? "[GECTI]" : "[KALDI]", no, g1, g3);
                        7'd13: $display("%s %2d. Telefon tam sag: sol R=%0d sag L=%0d, sag sinyal", ok ? "[GECTI]" : "[KALDI]", no, g0, g3);
                        7'd16: $display("%s %2d. Telefon ileri + GERI butonu: sol L=%0d sag L=%0d, buton oncelikli, LED3 sonuk", ok ? "[GECTI]" : "[KALDI]", no, g1, g3);
                        7'd18: $display("%s %2d. Telefon sustu: 350 ms sonra motorlar 0, LED2 yanip sonuyor (%0d kenar)", ok ? "[GECTI]" : "[KALDI]", no, k_led2);
                        7'd19: $display("%s %2d. EK1 korna basili: buzzer 1", ok ? "[GECTI]" : "[KALDI]", no);
                        7'd20: $display("%s %2d. EK1 birakildi: buzzer 0", ok ? "[GECTI]" : "[KALDI]", no);
                        7'd24: $display("%s %2d. EK2 1 kez (kademe 1): ILERI sol=%0d sag=%0d (beklenen 1250 = %%50)", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd29: $display("%s %2d. EK2 2 kez (kademe 2): ILERI sol=%0d sag=%0d (beklenen 1875 = %%75)", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd34: $display("%s %2d. EK2 3 kez (kademe 3): ILERI sol=%0d sag=%0d (beklenen 2500 = %%100)", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd37: $display("%s %2d. Kademe 3, telefon ileri+sag: sol R=%0d, sag 0 (sinir)", ok ? "[GECTI]" : "[KALDI]", no, g0);
                        7'd42: $display("%s %2d. EK2 4 kez (kademe 3 -> 0): ILERI sol=%0d sag=%0d (beklenen 751)", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd46: $display("%s %2d. Telefon bagliyken ILERI+GERI: motorlar 0 (R/L %0d %0d %0d %0d), telefon devralmadi, LED3 sonuk, fren", ok ? "[GECTI]" : "[KALDI]", no, g0, g1, g2, g3);
                        7'd48: $display("%s %2d. Celiskili butonlar birakildi: telefon geri geldi, sol R=%0d sag R=%0d", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd50: $display("%s %2d. Telefon bagliyken SOL+SAG: motorlar 0 (R/L %0d %0d %0d %0d)", ok ? "[GECTI]" : "[KALDI]", no, g0, g1, g2, g3);
                        7'd53: $display("%s %2d. Telefon bagliyken dort yon birden: motorlar 0", ok ? "[GECTI]" : "[KALDI]", no);
                        7'd56: $display("%s %2d. ILERI+GERI+SAG (telefon bagli): ileri/geri iptal, yerinde saga sol R=%0d sag L=%0d", ok ? "[GECTI]" : "[KALDI]", no, g0, g3);
                        7'd59: $display("%s %2d. ILERI+GERI+SOL (telefon bagli): yerinde sola sol L=%0d sag R=%0d", ok ? "[GECTI]" : "[KALDI]", no, g1, g2);
                        7'd62: $display("%s %2d. Celiskili ciftten GERI birakildi: ILERI gecerli, sol R=%0d sag R=%0d, buton modu", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd65: $display("%s %2d. Telefon surerken SAG butonu: buton devraldi, yerinde saga R=%0d L=%0d", ok ? "[GECTI]" : "[KALDI]", no, g0, g3);
                        7'd67: $display("%s %2d. SAG birakildi: telefon kontrolu geri geldi, sol R=%0d sag R=%0d, LED3", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd70: $display("%s %2d. Telefonla surerken EK2 (kademe 0 -> 1): sol=%0d sag=%0d (beklenen 1250), mod degismedi", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd75: $display("%s %2d. Surerken kademe 3: sol=%0d sag=%0d (beklenen 2500)", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd77: $display("%s %2d. Kademe 3, ileri + hafif sag (fark 250 > 200): sol=%0d sag=%0d, sag sinyal yandi", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd80: $display("%s %2d. Ayni komut kademe 0'da (fark 75 < 200): sol=%0d sag=%0d, sinyal yanmadi", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd82: $display("%s %2d. Pozitif doyma \"4095,4095\": sol R=%0d (5000 -> 2500 -> 751), sag 0", ok ? "[GECTI]" : "[KALDI]", no, g0);
                        7'd84: $display("%s %2d. Negatif doyma \"4095,0\": sol 0, sag L=%0d (-5000 -> -2500 -> -752)", ok ? "[GECTI]" : "[KALDI]", no, g3);
                        7'd87: $display("%s %2d. Iki motor ayni saatte ileri -> geri: sol L=%0d sag L=%0d", ok ? "[GECTI]" : "[KALDI]", no, g1, g3);
                        7'd89: $display("%s %2d. Ayni anda korna + EK2 + bozuk telefon satiri: buzzer caldi", ok ? "[GECTI]" : "[KALDI]", no);
                        7'd90: $display("%s %2d. ... ardindan kademe 1 (sol=%0d sag=%0d), telefon kesilmedi (LED2 sabit), korna sustu", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        7'd91: $display("%s %2d. 3 s sabit telefon komutu: gorev orani sabit (%0d/%0d), lamba ve LED'lerde %0d degisim", ok ? "[GECTI]" : "[KALDI]", no, g0, g2, degisim);
                        7'd93: $display("%s %2d. Telefon koptu: motorlar 0, far sonuk, dortluler birlikte, LED2 yanip sonuyor", ok ? "[GECTI]" : "[KALDI]", no);
                        7'd95: $display("%s %2d. Baglanti yokken ILERI butonu calisiyor: sol R=%0d sag R=%0d", ok ? "[GECTI]" : "[KALDI]", no, g0, g2);
                        default: ;
                    endcase
                    if (ok) gecti = gecti + 1; else hata = hata + 1;
                end

                if (adim == SON) begin
                    ok = cak0 == 0 && cak1 == 0;
                    $display("%s %2d. Butun test boyunca RPWM ve LPWM birlikte 1 olmadi: sol %0d, sag %0d saat", ok ? "[GECTI]" : "[KALDI]", no + 1, cak0, cak1);
                    if (ok) gecti = gecti + 1; else hata = hata + 1;
                    ok = min0 >= OLU && min1 >= OLU && ydeg0 >= 4 && ydeg1 >= 4;
                    $display("%s %2d. Her motorda ayri olculen en kisa ters yon boslugu: sol %0d saat (%0d degisim), sag %0d saat (%0d degisim), gereken %0d",
                             ok ? "[GECTI]" : "[KALDI]", no + 2, min0, ydeg0, min1, ydeg1, OLU);
                    if (ok) gecti = gecti + 1; else hata = hata + 1;
                    ok = orta == 0;
                    $display("%s %2d. Butun darbeler ortak PWM periyodunun basinda basladi (%0d istisna); darbe sayisi sol R/L %0d/%0d, sag R/L %0d/%0d",
                             ok ? "[GECTI]" : "[KALDI]", no + 3, orta, dr0, dl0, dr1, dl1);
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
