// =============================================================================
// tb_motor_pwm.v  -  Kontroller:
//   1) RPWM ve LPWM hicbir an birlikte 1 degil
//   2) Yon degisiminde en az 2 ms (100_000 cevrim) ikisi de 0
//   3) Duty dogru (her yonde yuksek kalma suresi / periyot)
// Calistirma: iverilog -o sim tb/tb_motor_pwm.v rtl/motor_pwm.v && vvp sim
// =============================================================================
`timescale 1ns/1ps
module tb_motor_pwm;
    localparam PERIYOT   = 2500;
    localparam OLU_ZAMAN = 100_000;   // 2 ms

    reg clk = 0, rst = 1;
    reg signed [15:0] hiz = 0;
    reg [11:0] sayac = 0;
    wire rpwm, lpwm;

    always #10 clk = ~clk;   // 50 MHz

    always @(posedge clk)
        sayac <= (rst || sayac == PERIYOT - 1) ? 12'd0 : sayac + 12'd1;

    motor_pwm #(.PERIYOT(PERIYOT), .OLU_ZAMAN(OLU_ZAMAN)) dut (
        .clk(clk), .rst(rst), .hiz(hiz), .sayac(sayac), .rpwm(rpwm), .lpwm(lpwm)
    );

    integer hata = 0;
    integer cevrim = 0;
    integer son_r = -1, son_l = -1;   // en son 1 oldugu cevrim
    integer min_bosluk = 1 << 30;

    always @(posedge clk) begin
        cevrim = cevrim + 1;
        if (rpwm && lpwm) begin
            hata = hata + 1;
            $display("HATA: RPWM ve LPWM birlikte 1 (cevrim %0d)", cevrim);
        end
        // yon degisimi: once diger cikis 1 olmus, simdi bu 1 oluyor
        if (lpwm && son_r >= 0 && son_r > son_l) begin
            if (cevrim - son_r < min_bosluk) min_bosluk = cevrim - son_r;
            $display("  ileri->geri gecis bosluk = %0d cevrim (%.3f ms)", cevrim - son_r, (cevrim - son_r) * 20.0e-6);
        end
        if (rpwm && son_l >= 0 && son_l > son_r) begin
            if (cevrim - son_l < min_bosluk) min_bosluk = cevrim - son_l;
            $display("  geri->ileri gecis bosluk = %0d cevrim (%.3f ms)", cevrim - son_l, (cevrim - son_l) * 20.0e-6);
        end
        if (rpwm) son_r = cevrim;
        if (lpwm) son_l = cevrim;
    end

    // N periyot boyunca duty olc
    task duty_olc(input integer beklenen_yuksek, input bek_r, input [8*20-1:0] ad);
        integer k, r_say, l_say;
        begin
            r_say = 0; l_say = 0;
            @(posedge clk); while (sayac != 0) @(posedge clk);
            for (k = 0; k < 4 * PERIYOT; k = k + 1) begin
                @(posedge clk);
                r_say = r_say + rpwm;
                l_say = l_say + lpwm;
            end
            if ((bek_r ? r_say : l_say) != 4 * beklenen_yuksek || (bek_r ? l_say : r_say) != 0) begin
                hata = hata + 1;
                $display("HATA  %-20s r=%0d l=%0d (beklenen %0d)", ad, r_say, l_say, 4 * beklenen_yuksek);
            end else
                $display("OK    %-20s duty = %0d/%0d", ad, (bek_r ? r_say : l_say) / 4, PERIYOT);
        end
    endtask

    initial begin
        repeat (5) @(posedge clk);
        rst = 0;

        hiz = 750;   repeat (OLU_ZAMAN + 3 * PERIYOT) @(posedge clk);
        duty_olc(750, 1, "ileri 750");

        hiz = -500;  repeat (OLU_ZAMAN + 3 * PERIYOT) @(posedge clk);
        duty_olc(500, 0, "geri -500");

        hiz = 3000;  repeat (OLU_ZAMAN + 3 * PERIYOT) @(posedge clk);   // sinir ustu -> %100
        duty_olc(PERIYOT, 1, "ileri 3000 (>%100)");

        hiz = -2500; repeat (OLU_ZAMAN + 3 * PERIYOT) @(posedge clk);
        duty_olc(PERIYOT, 0, "geri %100");

        // hizli yon degisimi: ileri/geri her 0.5 ms'de bir
        repeat (6) begin
            hiz = 600;  repeat (25_000) @(posedge clk);
            hiz = -600; repeat (25_000) @(posedge clk);
        end
        hiz = 600;  repeat (OLU_ZAMAN + 2 * PERIYOT) @(posedge clk);

        hiz = 0; repeat (2 * PERIYOT) @(posedge clk);
        duty_olc(0, 1, "dur");

        $display("--------------------------------------------");
        $display("En kucuk yon degisim boslugu: %0d cevrim (%.3f ms), gereken >= %0d",
                 min_bosluk, min_bosluk * 20.0e-6, OLU_ZAMAN);
        if (min_bosluk < OLU_ZAMAN) begin
            hata = hata + 1;
            $display("HATA: olu zaman 2 ms'den kisa");
        end
        if (hata == 0) $display("SONUC: motor_pwm testlerinin hepsi GECTI");
        else           $display("SONUC: %0d HATA", hata);
        $finish;
    end
endmodule
