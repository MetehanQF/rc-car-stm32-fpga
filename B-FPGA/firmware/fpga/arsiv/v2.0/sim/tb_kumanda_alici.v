// =============================================================================
// tb_kumanda_alici.v — kumanda_alici (Kişi 3: uart_rx + cmd_parser +
// joystick_map + bekçi) için kendi kendini kontrol eden testbench.
//
// CLK_HZ = 1 152 000 verilir: 115200 baud'da bit başına tam 10 saat; 1 ms = 1152
// saat. Bekçi süresi yine gerçek 300 ms. ESP32'nin yerine tb_uart_verici satır
// gönderir. Saatli adım makinesi: Icarus ve CXXRTL'de aynı çalışır.
// =============================================================================
`timescale 1ns/1ps

module tb_kumanda_alici
`ifdef CXXRTL
    (input wire clk, output reg bitti);
`else
    ;
    reg clk = 1'b0;
    reg bitti;
    always #10 clk = ~clk;
`endif

    localparam CLK_HZ = 1_152_000;
    localparam BIT    = 10;
    localparam MS     = CLK_HZ / 1000;     // 1152 saat
    localparam OUT    = 2500;

    reg rst = 1'b1;

    // ---------------- ESP32 yerine UART verici ----------------
    reg            basla = 1'b0;
    reg [8*16-1:0] satir = 0;
    reg            bozuk = 1'b0;
    wire           rx, mesgul;
    tb_uart_verici #(.BIT(BIT)) esp (.clk(clk), .basla(basla), .satir(satir),
                                     .bozuk_stop(bozuk), .tx(rx), .mesgul(mesgul));

    // ---------------- Test edilen modüller ----------------
    wire signed [15:0] gaz, dir, inv_gaz, inv_dir;
    wire               bag, inv_bag;

    kumanda_alici #(.CLK_HZ(CLK_HZ), .BAUD(115_200), .TIMEOUT_MS(300),
                    .CENTER(2048), .DEADZONE(200), .OUT_MAX(OUT),
                    .INVERT_X(0), .INVERT_Y(0)) dut (
        .clk(clk), .rst(rst), .uart_rx(rx),
        .bt_gaz(gaz), .bt_direksiyon(dir), .baglanti_var(bag));

    // INVERT kontrolü için ikinci örnek, aynı hatta
    kumanda_alici #(.CLK_HZ(CLK_HZ), .BAUD(115_200), .TIMEOUT_MS(300),
                    .CENTER(2048), .DEADZONE(200), .OUT_MAX(OUT),
                    .INVERT_X(1), .INVERT_Y(1)) dut_inv (
        .clk(clk), .rst(rst), .uart_rx(rx),
        .bt_gaz(inv_gaz), .bt_direksiyon(inv_dir), .baglanti_var(inv_bag));

    // Gözlemci: dut'un içindekiyle aynı uart_rx + cmd_parser, aynı hatta.
    // Kabul edilen satırları (cmd_valid) saymak için; hiyerarşik referans
    // (dut.cmd_valid) her simülatörde desteklenmediği için bu yol seçildi.
    wire [7:0]  g_bayt;
    wire        g_bayt_gecerli, g_gecerli;
    wire [11:0] g_x, g_y;
    uart_rx #(.CLK_HZ(CLK_HZ), .BAUD(115_200)) gozlem_rx (
        .clk(clk), .rst(rst), .rx(rx), .data(g_bayt), .valid(g_bayt_gecerli));
    cmd_parser gozlem_parser (
        .clk(clk), .rst(rst), .data(g_bayt), .valid(g_bayt_gecerli),
        .x(g_x), .y(g_y), .cmd_valid(g_gecerli));

    // ---------------- Ölçümler ----------------
    reg [15:0] komut_say = 0;        // kabul edilen satır (cmd_valid darbesi)
    reg [15:0] komut_once = 0;       // bozuk satırlardan önceki değer
    reg        bag_dustu = 0;        // 10 Hz akış sırasında baglanti_var hiç 0 oldu mu
    reg signed [15:0] kayit_gaz = 0, kayit_dir = 0;
    always @(posedge clk) if (g_gecerli) komut_say <= komut_say + 1;

    // ---------------- Adımlar: gönderilecek satır, süre ----------------
    reg [5:0]  adim = 0;
    reg [31:0] say  = 0;
    reg [31:0] sure;
    reg [8*16-1:0] adim_satir;
    reg            adim_gonder;
    always @* begin
        adim_gonder = 1'b1;
        adim_satir  = 0;
        sure        = 5 * MS;               // satır ~1 ms sürer
        case (adim)
            6'd0:  begin adim_gonder = 0; sure = 5; end                  // reset
            6'd1:  adim_satir = "\n";                                     // açılış boş satırı
            6'd2:  adim_satir = "2048,2048\n";
            6'd3:  adim_satir = "2048,4095\n";
            6'd4:  adim_satir = "2048,0\n";
            6'd5:  adim_satir = "0,2048\n";
            6'd6:  adim_satir = "4095,2048\n";
            6'd7:  adim_satir = "2200,1900\n";
            6'd8:  adim_satir = "3000,1000\015\n";                        // \r\n
            6'd9:  adim_satir = "12345,2048\n";
            6'd10: adim_satir = "20a8,2048\n";
            6'd11: adim_satir = "2048,,2048\n";
            6'd12: adim_satir = ",2048\n";
            6'd13: adim_satir = "5000,1\n";
            6'd14: adim_satir = "1,2,3\n";
            6'd15: adim_satir = "00001,2048\n";                           // 5 hane, değer küçük
            6'd16: adim_satir = "2048,4095\n";                            // çerçeve hatalı
            6'd17: adim_satir = "2048,4095\n";                            // bozuk satırla birleşir
            6'd18: adim_satir = "2048,4095\n";                            // toparlanma
            6'd19: begin adim_satir = "2048,3500\n"; sure = 800 * MS; end // 10 Hz akış
            6'd20: begin adim_gonder = 0; sure = 250 * MS; end            // sessizlik
            6'd21: begin adim_gonder = 0; sure = 60 * MS; end
            6'd22: adim_satir = "4095,4095\n";
            6'd23: begin adim_gonder = 0; sure = 3; end                   // çalışırken reset
            6'd24: adim_satir = "4095,4095\n";                            // resetten sonra ilk satır
            6'd25: adim_satir = "2048,4095\n";
            default: begin adim_gonder = 0; sure = 1; end
        endcase
    end

    function integer mutlak(input integer v);
        mutlak = (v < 0) ? -v : v;
    endfunction

    reg [7:0] hata = 0, gecti = 0;
    reg       ok;

    always @(posedge clk) begin
        basla <= 1'b0;
        if (say == 0) begin
            // ---- adım başı ----
            rst   <= (adim == 6'd0 || adim == 6'd23);
            bozuk <= (adim == 6'd16);
            if (adim_gonder) begin satir <= adim_satir; basla <= 1'b1; end
            if (adim == 6'd9) begin komut_once <= komut_say; kayit_gaz <= gaz; kayit_dir <= dir; end
            if (adim == 6'd19) bag_dustu <= 1'b0;
            say <= 1;
        end else begin
            // 10 Hz akış: her 100 ms'de bir satır daha
            if (adim == 6'd19 && say % (100 * MS) == 0 && !mesgul) basla <= 1'b1;
            if (adim == 6'd19 && say > 2 * MS && !bag) bag_dustu <= 1'b1;

            if (say == sure) begin
                case (adim)
                    6'd0:  ok = gaz == 0 && dir == 0 && !bag;
                    6'd1:  ok = gaz == 0 && dir == 0 && !bag && komut_say == 0;
                    6'd2:  ok = gaz == 0 && dir == 0 && bag;
                    6'd3:  ok = gaz == OUT && dir == 0 && bag;
                    6'd4:  ok = gaz == -OUT && dir == 0;
                    6'd5:  ok = gaz == 0 && dir == -OUT;
                    6'd6:  ok = gaz == 0 && dir == OUT;
                    6'd7:  ok = gaz == 0 && dir == 0 && bag;
                    6'd8:  ok = gaz < 0 && gaz > -OUT && dir > 0 && dir < OUT && inv_gaz > 0 && inv_dir < 0
                                && mutlak(gaz + inv_gaz) <= 2 && mutlak(dir + inv_dir) <= 2;
                    6'd9, 6'd10, 6'd11, 6'd12, 6'd13, 6'd14, 6'd15, 6'd16, 6'd17:
                           ok = gaz == kayit_gaz && dir == kayit_dir && komut_say == komut_once && bag;
                    6'd18: ok = gaz == OUT && dir == 0 && komut_say == komut_once + 1;
                    6'd19: ok = !bag_dustu && bag && gaz > 0 && gaz < OUT;
                    6'd20: ok = bag && gaz > 0;
                    6'd21: ok = !bag && gaz == 0 && dir == 0;
                    6'd22: ok = bag && gaz == OUT && dir == OUT;
                    6'd23: ok = !bag && gaz == 0 && dir == 0;
                    6'd24: ok = !bag && gaz == 0 && dir == 0;
                    6'd25: ok = bag && gaz == OUT && dir == 0;
                    default: ok = 1'b1;
                endcase

                case (adim)
                    6'd0:  $display("%s  1. Reset: baglanti yok, hizlar 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd1:  $display("%s  2. Acilis bos satiri \"\\n\": komut sayilmadi (ilk satir atilir)", ok ? "[GECTI]" : "[KALDI]");
                    6'd2:  $display("%s  3. \"2048,2048\" ortada -> gaz=%0d dir=%0d bag=%b", ok ? "[GECTI]" : "[KALDI]", gaz, dir, bag);
                    6'd3:  $display("%s  4. \"2048,4095\" tam ileri -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", gaz, dir);
                    6'd4:  $display("%s  5. \"2048,0\" tam geri -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", gaz, dir);
                    6'd5:  $display("%s  6. \"0,2048\" tam sol -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", gaz, dir);
                    6'd6:  $display("%s  7. \"4095,2048\" tam sag -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", gaz, dir);
                    6'd7:  $display("%s  8. \"2200,1900\" olu bolge -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", gaz, dir);
                    6'd8:  $display("%s  9. \"3000,1000\\r\" ara deger -> gaz=%0d dir=%0d; INVERT: gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", gaz, dir, inv_gaz, inv_dir);
                    6'd9:  $display("%s 10. \"12345,2048\" 5 hane: atildi", ok ? "[GECTI]" : "[KALDI]");
                    6'd10: $display("%s 11. \"20a8,2048\" harf: atildi", ok ? "[GECTI]" : "[KALDI]");
                    6'd11: $display("%s 12. \"2048,,2048\" cift virgul: atildi", ok ? "[GECTI]" : "[KALDI]");
                    6'd12: $display("%s 13. \",2048\" bos x: atildi", ok ? "[GECTI]" : "[KALDI]");
                    6'd13: $display("%s 14. \"5000,1\" 4095'ten buyuk: atildi", ok ? "[GECTI]" : "[KALDI]");
                    6'd14: $display("%s 15. \"1,2,3\" uc alan: atildi", ok ? "[GECTI]" : "[KALDI]");
                    6'd15: $display("%s 16. \"00001,2048\" 5 hane ama degeri kucuk: atildi (en fazla 4 hane kurali)", ok ? "[GECTI]" : "[KALDI]");
                    6'd16: $display("%s 17. Stop biti bozuk satir (cerceve hatasi): atildi", ok ? "[GECTI]" : "[KALDI]");
                    6'd17: $display("%s 18. Satir sonu kaybolunca sonraki satirla birlesti, o da atildi (yanlis komut yok)", ok ? "[GECTI]" : "[KALDI]");
                    6'd18: $display("%s 19. Bozuk satirlardan sonra toparlanma -> gaz=%0d (kabul %0d, once %0d)", ok ? "[GECTI]" : "[KALDI]", gaz, komut_say, komut_once);
                    6'd19: $display("%s 20. 10 Hz akis (8 satir, 800 ms): baglanti hic dusmedi, gaz=%0d", ok ? "[GECTI]" : "[KALDI]", gaz);
                    6'd20: $display("%s 21. 250 ms sessizlik: hala bagli (bekci 300 ms)", ok ? "[GECTI]" : "[KALDI]");
                    6'd21: $display("%s 22. 310 ms sessizlik: baglanti_var 0, hizlar 0 (arac durur)", ok ? "[GECTI]" : "[KALDI]");
                    6'd22: $display("%s 23. Kumanda geri geldi \"4095,4095\" -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", gaz, dir);
                    6'd23: $display("%s 24. Calisirken reset: baglanti yok, hizlar 0", ok ? "[GECTI]" : "[KALDI]");
                    6'd24: $display("%s 25. Resetten sonraki ilk satir atildi", ok ? "[GECTI]" : "[KALDI]");
                    6'd25: $display("%s 26. Ikinci satir islendi -> gaz=%0d", ok ? "[GECTI]" : "[KALDI]", gaz);
                    default: ;
                endcase

                if (ok) gecti <= gecti + 1; else hata <= hata + 1;
                if (adim == 6'd25) begin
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
