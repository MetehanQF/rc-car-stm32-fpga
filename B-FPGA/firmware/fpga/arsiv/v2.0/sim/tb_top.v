// =============================================================================
// tb_top.v — TÜM SİSTEM testbench'i: top (Kişi 1 + 2 + 3 + 4 birlikte).
//
// Butonlara basılır, ESP32 yerine tb_uart_verici telefon satırları gönderir,
// dört PWM çıkışında görev oranı ölçülür (yüksek kalma / pencere × 2500),
// lambalar, kart LED'leri ve buzzer okunur.
// CLK_HZ = 1 152 000 (UART'ta bit başına 10 saat), POR_BIT = 6. Bütün süreler
// (20 ms debounce, 300 ms bekçi, 2 ms ölü zaman, 0,5 s fren) buna göre ölçeklenir.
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
    localparam TOL    = 5;                      // görev oranı toleransı (2500 üzerinden)

    // ---------------- Butonlar (1 = basılı) ----------------
    reg b_il = 0, b_ge = 0, b_so = 0, b_sa = 0, b_e1 = 0, b_e2 = 0;

    // ---------------- ESP32 yerine UART verici ----------------
    reg            basla = 0;
    reg [8*16-1:0] satir = 0;
    wire           uart, mesgul;
    tb_uart_verici #(.BIT(10)) esp (.clk(clk), .basla(basla), .satir(satir),
                                    .bozuk_stop(1'b0), .tx(uart), .mesgul(mesgul));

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
    reg [5:0]  adim = 0;
    reg [31:0] say  = 0;
    reg [31:0] sure_ms;
    reg [5:0]  btn;                 // {il, ge, so, sa, e1, e2}
    reg        tel_ac, olc;
    reg [2:0]  kod;                 // telefonun gönderdiği satır
    always @* begin
        btn = 6'b000000; tel_ac = 0; kod = 0; olc = 0; sure_ms = 100;
        case (adim)
            6'd0:  sure_ms = 200;                                    // açılış
            6'd1:  begin sure_ms = 1000; olc = 1; end                // boşta
            6'd2:  btn = 6'b100000;                                  // İLERİ
            6'd3:  begin btn = 6'b100000; olc = 1; end
            6'd4:  ;                                                 // bırak
            6'd5:  begin sure_ms = 50; olc = 1; end
            6'd6:  btn = 6'b000100;                                  // SAĞ
            6'd7:  begin btn = 6'b000100; sure_ms = 700; olc = 1; end
            6'd8:  begin tel_ac = 1; kod = 1; sure_ms = 400; end     // telefon: tam ileri
            6'd9:  begin tel_ac = 1; kod = 1; sure_ms = 200; olc = 1; end
            6'd10: begin tel_ac = 1; kod = 2; sure_ms = 300; end     // tam geri
            6'd11: begin tel_ac = 1; kod = 2; sure_ms = 200; olc = 1; end
            6'd12: begin tel_ac = 1; kod = 3; sure_ms = 300; end     // tam sağ
            6'd13: begin tel_ac = 1; kod = 3; sure_ms = 700; olc = 1; end
            6'd14: begin tel_ac = 1; kod = 1; sure_ms = 200; end     // ileri + GERİ butonu
            6'd15: begin tel_ac = 1; kod = 1; btn = 6'b010000; end
            6'd16: begin tel_ac = 1; kod = 1; btn = 6'b010000; sure_ms = 200; olc = 1; end
            6'd17: sure_ms = 350;                                    // telefon sustu
            6'd18: begin sure_ms = 300; olc = 1; end
            6'd19: begin btn = 6'b000010; sure_ms = 40; end          // EK1 korna
            6'd20: sure_ms = 40;
            // EK2 kademe 1, 2, 3: (bas 40, bırak 40, İLERİ 100, İLERİ ölç 100, bırak 50)
            6'd21, 6'd26, 6'd31: begin btn = 6'b000001; sure_ms = 40; end
            6'd22, 6'd27, 6'd32: sure_ms = 40;
            6'd23, 6'd28, 6'd33: btn = 6'b100000;
            6'd24, 6'd29, 6'd34: begin btn = 6'b100000; olc = 1; end
            6'd25, 6'd30, 6'd35: sure_ms = 50;
            6'd36: begin tel_ac = 1; kod = 4; sure_ms = 300; end     // kademe 3, ileri+sağ
            6'd37: begin tel_ac = 1; kod = 4; sure_ms = 200; olc = 1; end
            6'd38: sure_ms = 400;
            6'd39: begin btn = 6'b000001; sure_ms = 40; end          // EK2 4. basış
            6'd40: sure_ms = 40;
            6'd41: btn = 6'b100000;
            6'd42: begin btn = 6'b100000; olc = 1; end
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
            default: kod_satir = "2048,2048\n";
        endcase
    end

    // ---------------- Telefon: açıkken her 100 ms'de bir satır ----------------
    reg [31:0] tel_say = 0;
    always @(posedge clk) begin
        basla <= 1'b0;
        if (adim == 6'd8 && say == 1) begin              // açılış boş satırı
            satir <= "\n"; basla <= 1'b1;
        end else if (!tel_ac)
            tel_say <= 0;
        else if (tel_say >= 100 * MS && !mesgul) begin
            satir <= kod_satir; basla <= 1'b1; tel_say <= 0;
        end else
            tel_say <= tel_say + 1;
    end

    // ---------------- Sürekli gözlem: çakışma ve ölü zaman ----------------
    reg [31:0] zaman = 0;
    reg [31:0] cakisma = 0;
    reg [31:0] min_bosluk = 32'hFFFF_FFFF;
    reg [31:0] son_r [0:1];
    reg [31:0] son_l [0:1];
    reg        r_var [0:1];
    reg        l_var [0:1];
    integer m;
    initial for (m = 0; m < 2; m = m + 1) begin son_r[m] = 0; son_l[m] = 0; r_var[m] = 0; l_var[m] = 0; end

    wire r_pin [0:1];
    wire l_pin [0:1];
    assign r_pin[0] = sol_r; assign l_pin[0] = sol_l;
    assign r_pin[1] = sag_r; assign l_pin[1] = sag_l;

    always @(posedge clk) begin
        zaman <= zaman + 1;
        if ((sol_r && sol_l) || (sag_r && sag_l)) cakisma <= cakisma + 1;
        for (m = 0; m < 2; m = m + 1) begin
            if (r_pin[m]) begin
                if (l_var[m] && (!r_var[m] || son_l[m] > son_r[m]) && zaman - son_l[m] < min_bosluk)
                    min_bosluk <= zaman - son_l[m];
                son_r[m] <= zaman; r_var[m] <= 1;
            end
            if (l_pin[m]) begin
                if (r_var[m] && (!l_var[m] || son_r[m] > son_l[m]) && zaman - son_r[m] < min_bosluk)
                    min_bosluk <= zaman - son_r[m];
                son_l[m] <= zaman; l_var[m] <= 1;
            end
        end
    end

    // ---------------- Adım içi ölçümler ----------------
    reg [31:0] y_sr = 0, y_sl = 0, y_gr = 0, y_gl = 0;    // PWM yüksek kalma
    reg [31:0] pencere = 0;
    reg [15:0] k_sol = 0, k_sag = 0, k_led2 = 0, farkli = 0;
    reg        d_sol = 0, d_sag = 0, d_led2 = 0;

    function integer gorev(input [31:0] yuksek, input [31:0] pen);
        gorev = (yuksek * 2500 + pen / 2) / pen;
    endfunction
    function yakin(input integer a, input integer b);
        yakin = (a - b <= TOL) && (b - a <= TOL);
    endfunction

    integer g0, g1, g2, g3;
    reg [7:0] hata = 0, gecti = 0;
    reg       ok, kontrol;

    always @(posedge clk) begin
        d_sol <= l_sol; d_sag <= l_sag; d_led2 <= led[1];
        if (say == 0) begin
            {b_il, b_ge, b_so, b_sa, b_e1, b_e2} <= btn;
            y_sr <= 0; y_sl <= 0; y_gr <= 0; y_gl <= 0; pencere <= 0;
            k_sol <= 0; k_sag <= 0; k_led2 <= 0; farkli <= 0;
            say <= 1;
        end else begin
            if (olc && say < sure) begin
                pencere <= pencere + 1;
                if (sol_r) y_sr <= y_sr + 1;
                if (sol_l) y_sl <= y_sl + 1;
                if (sag_r) y_gr <= y_gr + 1;
                if (sag_l) y_gl <= y_gl + 1;
                if (l_sol & ~d_sol) k_sol <= k_sol + 1;
                if (l_sag & ~d_sag) k_sag <= k_sag + 1;
                if (led[1] & ~d_led2) k_led2 <= k_led2 + 1;
                if (say > 3 && l_sol != l_sag) farkli <= farkli + 1;
            end

            if (say == sure) begin
                g0 = olc ? gorev(y_sr, pencere) : 0;
                g1 = olc ? gorev(y_sl, pencere) : 0;
                g2 = olc ? gorev(y_gr, pencere) : 0;
                g3 = olc ? gorev(y_gl, pencere) : 0;
                kontrol = 1; ok = 1;
                case (adim)
                    6'd1:  ok = g0 == 0 && g1 == 0 && g2 == 0 && g3 == 0 && l_fren && !l_far && k_sol >= 1 && farkli == 0;
                    6'd3:  ok = yakin(g0, 751) && yakin(g2, 751) && g1 == 0 && g3 == 0 && l_far && led[3] && !led[2];
                    6'd5:  ok = g0 + g1 + g2 + g3 == 0 && l_fren;
                    6'd7:  ok = yakin(g0, 511) && yakin(g3, 511) && g1 == 0 && g2 == 0 && k_sag >= 1 && k_sol == 0;
                    6'd9:  ok = yakin(g0, 751) && yakin(g2, 751) && led[1] && led[2];
                    6'd11: ok = yakin(g1, 751) && yakin(g3, 751) && g0 == 0 && g2 == 0 && l_geri;
                    6'd13: ok = yakin(g0, 751) && yakin(g3, 751) && k_sag >= 1;
                    6'd16: ok = yakin(g1, 751) && yakin(g3, 751) && !led[2];
                    6'd18: ok = g0 + g1 + g2 + g3 == 0 && !led[2] && k_led2 >= 1;
                    6'd19: ok = buzzer;
                    6'd20: ok = !buzzer;
                    6'd24: ok = yakin(g0, 1250) && yakin(g2, 1250);
                    6'd29: ok = yakin(g0, 1875) && yakin(g2, 1875);
                    6'd34: ok = yakin(g0, 2500) && yakin(g2, 2500);
                    6'd37: ok = yakin(g0, 2500) && g2 == 0 && g3 == 0;
                    6'd42: ok = yakin(g0, 751) && yakin(g2, 751);
                    default: kontrol = 0;
                endcase
                if (kontrol) begin
                    case (adim)
                        6'd1:  $display("%s  1. Acilis, kaynak yok (1 s): motorlar 0, fren, dortluler birlikte (%0d kenar), far sonuk", ok ? "[GECTI]" : "[KALDI]", k_sol);
                        6'd3:  $display("%s  2. ILERI butonu: sol R=%0d sag R=%0d (beklenen 751 = %%30), far, LED4", ok ? "[GECTI]" : "[KALDI]", g0, g2);
                        6'd5:  $display("%s  3. Buton birakildi: motorlar 0, fren", ok ? "[GECTI]" : "[KALDI]");
                        6'd7:  $display("%s  4. SAG butonu: sol R=%0d sag L=%0d (yerinde donus, 511), sag sinyal %0d kenar", ok ? "[GECTI]" : "[KALDI]", g0, g3, k_sag);
                        6'd9:  $display("%s  5. Telefon tam ileri: sol R=%0d sag R=%0d, LED2 (bagli) ve LED3 (telefon) yanik", ok ? "[GECTI]" : "[KALDI]", g0, g2);
                        6'd11: $display("%s  6. Telefon tam geri: sol L=%0d sag L=%0d, geri vites lambasi", ok ? "[GECTI]" : "[KALDI]", g1, g3);
                        6'd13: $display("%s  7. Telefon tam sag: sol R=%0d sag L=%0d, sag sinyal", ok ? "[GECTI]" : "[KALDI]", g0, g3);
                        6'd16: $display("%s  8. Telefon ileri + GERI butonu: sol L=%0d sag L=%0d, buton oncelikli, LED3 sonuk", ok ? "[GECTI]" : "[KALDI]", g1, g3);
                        6'd18: $display("%s  9. Telefon sustu: 350 ms sonra motorlar 0, LED2 yanip sonuyor (%0d kenar)", ok ? "[GECTI]" : "[KALDI]", k_led2);
                        6'd19: $display("%s 10. EK1 korna basili: buzzer 1", ok ? "[GECTI]" : "[KALDI]");
                        6'd20: $display("%s 11. EK1 birakildi: buzzer 0", ok ? "[GECTI]" : "[KALDI]");
                        6'd24: $display("%s 12. EK2 1 kez (kademe 1): ILERI sol=%0d sag=%0d (beklenen 1250 = %%50)", ok ? "[GECTI]" : "[KALDI]", g0, g2);
                        6'd29: $display("%s 13. EK2 2 kez (kademe 2): ILERI sol=%0d sag=%0d (beklenen 1875 = %%75)", ok ? "[GECTI]" : "[KALDI]", g0, g2);
                        6'd34: $display("%s 14. EK2 3 kez (kademe 3): ILERI sol=%0d sag=%0d (beklenen 2500 = %%100)", ok ? "[GECTI]" : "[KALDI]", g0, g2);
                        6'd37: $display("%s 15. Kademe 3, telefon ileri+sag: sol R=%0d, sag 0 (sinir)", ok ? "[GECTI]" : "[KALDI]", g0);
                        6'd42: $display("%s 16. EK2 4 kez (basa dondu): ILERI sol=%0d sag=%0d (beklenen 751)", ok ? "[GECTI]" : "[KALDI]", g0, g2);
                        default: ;
                    endcase
                    if (ok) gecti <= gecti + 1; else hata <= hata + 1;
                end

                if (adim == 6'd42) begin
                    $display("%s 17. Butun test boyunca hicbir motorda RPWM ve LPWM birlikte 1 olmadi (%0d)",
                             cakisma == 0 ? "[GECTI]" : "[KALDI]", cakisma);
                    $display("%s 18. Yon degisimlerinde en kisa bosluk %0d saat (gereken %0d = 2 ms)",
                             min_bosluk >= OLU ? "[GECTI]" : "[KALDI]", min_bosluk, OLU);
                    if (hata == 0 && ok && cakisma == 0 && min_bosluk >= OLU)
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
