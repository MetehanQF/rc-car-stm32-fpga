// =============================================================================
// tb_kumanda_alici.v — kumanda_alici (Kişi 3: uart_rx + cmd_parser +
// joystick_map + bekçi) için kendi kendini kontrol eden testbench.
//
// CLK_HZ = 1 152 000 verilir: 115200 baud'da bit başına tam 10 saat; 1 ms = 1152
// saat. Bekçi süresi yine gerçek 300 ms = 345 600 saat. ESP32'nin yerine
// tb_uart_verici satır gönderir; hatta testbench gürültü darbesi (glitch) ekleyebilir.
//
// Beklenen değerler testbench'te bağımsız hesaplanır (ref_joy: doğrudan oran
// hesabı). Bir satırın kabul edilip edilmediği yalnızca DUT çıkışlarından anlaşılır:
// reddedilmesi gereken satırlar, kabul edilseler çıkışı değiştirecek şekilde seçildi.
// (v2.0'daki "gözlemci" uart_rx + cmd_parser örneği, tasarımla aynı hatayı
// paylaşabileceği için kaldırıldı.)
// Saatli adım makinesi: Icarus ve CXXRTL'de aynı çalışır.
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
    localparam MS     = CLK_HZ / 1000;          // 1152 saat
    localparam T      = CLK_HZ / 1000 * 300;    // bekçi: 345 600 saat
    localparam OUT    = 2500;
    localparam SON    = 6'd48;

    reg rst = 1'b1;

    // ---------------- ESP32 yerine UART verici + gürültü ----------------
    reg            basla = 1'b0;
    reg [8*16-1:0] satir = 0;
    reg [4:0]      bozuk = 5'd0;
    reg            gurultu = 1'b0;              // 1 iken hat 0'a çekilir
    wire           tx, mesgul;
    wire           rx = tx & ~gurultu;
    tb_uart_verici #(.BIT(BIT)) esp (.clk(clk), .basla(basla), .satir(satir),
                                     .bozuk_no(bozuk), .tx(tx), .mesgul(mesgul));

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

    // ---------------- Bağımsız referans: joystick eşleme ----------------
    function integer ref_joy(input integer raw);
        integer mag, span;
        begin
            if (raw < 2048) begin mag = 2048 - raw; span = 1848; end
            else            begin mag = raw - 2048; span = 1847; end
            if (mag <= 200) ref_joy = 0;
            else            ref_joy = ((raw < 2048) ? -1 : 1) * ((2500 * (mag - 200)) / span);
        end
    endfunction
    function yakin(input integer a, input integer b);     // |a - b| <= 1
        yakin = (a - b <= 1) && (b - a <= 1);
    endfunction
    function integer mutlak(input integer v);
        mutlak = (v < 0) ? -v : v;
    endfunction

    // ---------------- Ölçümler ----------------
    reg [31:0] zaman = 0;
    reg        bag_d = 0;
    reg [31:0] son_yukselis = 0, son_dusus = 0;
    reg [15:0] dusus_say = 0;                  // adım içinde bag'in düşme sayısı
    reg [31:0] dusuk_sure = 0;                 // adım içinde bag = 0 olan saat
    reg        bag_dustu = 0;                  // 10 Hz akışta bağlantı düştü mü
    reg        eski_komut = 0;                 // yeniden bağlanınca eski komut göründü mü
    reg        b299 = 0, b301 = 0;             // bağlanmadan 299 / 301 ms sonra bag
    reg [31:0] t_basla = 0, t_onceki = 0;      // satırın gönderilmeye başladığı saat
    reg signed [15:0] kayit_gaz = 0, kayit_dir = 0;

    always @(posedge clk) begin
        zaman <= zaman + 1;
        bag_d <= bag;
        if (bag & ~bag_d)  son_yukselis <= zaman;
        if (~bag & bag_d)  son_dusus    <= zaman;
    end

    // ---------------- Adımlar: gönderilecek satır, süre, hata ----------------
    reg [5:0]  adim = 0;
    reg [31:0] say  = 0;
    reg [31:0] sure;
    reg [8*16-1:0] adim_satir;
    reg            adim_gonder, kontrol;
    reg [4:0]      adim_bozuk;
    always @* begin
        adim_gonder = 1'b1;
        adim_satir  = 0;
        adim_bozuk  = 5'd0;
        kontrol     = 1'b1;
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
            6'd16: adim_satir = "2048,\n";                                // boş y
            6'd17: begin adim_satir = "2048,4095\n"; adim_bozuk = 5'd10; end  // \n çerçeve hatalı
            6'd18: adim_satir = "2048,4095\n";                            // bozuk satırla birleşir
            6'd19: adim_satir = "2048,4095\n";                            // toparlanma
            6'd20: begin adim_satir = "3000,1000\n"; adim_bozuk = 5'd1; end   // x'in '3'ü
            6'd21: begin adim_satir = "3000,1000\n"; adim_bozuk = 5'd6; end   // y'nin '1'i
            6'd22: begin adim_satir = "3000,1000\n"; adim_bozuk = 5'd5; end   // virgül
            6'd23: adim_satir = "3000,1000\n";                            // toparlanma
            6'd24: begin adim_satir = "2048,4095\n"; sure = 6 * MS; end   // önce 4 saatlik gürültü
            6'd25: begin adim_satir = "3000,1000\n"; sure = 6 * MS; end   // önce 8 saatlik gürültü
            6'd26: adim_satir = "3000,1000\n";                            // toparlanma
            6'd27: adim_satir = "\015\n,\nab\n1,a\n,,\n";                   // art arda boş/hatalı: "\r", ",", "ab", "1,a", ",,"
            6'd28: adim_satir = "2048,4095\n";
            6'd29: adim_satir = "2248,1847\n";                            // ölü bölge sınırı
            6'd30: adim_satir = "1848,2249\n";
            6'd31: begin adim_satir = "2048,3500\n"; sure = 800 * MS; end // 10 Hz akış
            6'd32: begin adim_gonder = 0; sure = 150 * MS; end            // son satırdan 250 ms sonra
            6'd33: begin adim_gonder = 0; sure = 60 * MS; end            // son satırdan 310 ms sonra
            6'd34: adim_satir = "4095,4095\n";
            6'd35: begin adim_satir = "2048,40950\n"; sure = 400 * MS; end // yalnızca bozuk satırlar
            6'd36: adim_satir = "2048,0\n";                               // yeniden bağlan
            6'd37: begin adim_gonder = 0; sure = 400 * MS; end            // bekçi sınırı
            6'd38: begin adim_satir = "2048,4095\n"; sure = 10 * MS; kontrol = 0; end
            6'd39: begin adim_gonder = 0; sure = 310 * MS; end            // T sonra yeni satır
            6'd40: begin adim_gonder = 0; sure = 310 * MS; end            // T + 1 sonra yeni satır
            6'd41: begin adim_gonder = 0; sure = 3; end                   // hat 0 iken reset
            6'd42: begin adim_satir = "4095,4095\n"; sure = 12 * MS; end  // resetten sonraki ilk satır
            6'd43: adim_satir = "2048,4095\n";
            // bayt alınırken reset: UART START / DATA / STOP anında, çözücü Y_OKU'dayken
            6'd44: adim_satir = "2048,4095\n";                            // reset START'ta (say 15)
            6'd45: adim_satir = "2048,4095\n";                            // reset DATA'da (say 50)
            6'd46: adim_satir = "\n2048,409";                             // reset 9. baytın STOP'unda (say 910)
            6'd47: adim_satir = "4095,4095\n";                            // resetten sonraki ilk satır atılır
            6'd48: adim_satir = "2048,4095\n";
            default: begin adim_gonder = 0; sure = 1; end
        endcase
    end

    reg [7:0] hata = 0, gecti = 0, no = 0;
    reg       ok;

    always @(posedge clk) begin
        basla <= 1'b0;
        if (say == 0) begin
            // ---- adım başı ----
            rst   <= (adim == 6'd0 || adim == 6'd41);
            bozuk <= adim_bozuk;
            dusus_say <= 0; dusuk_sure <= 0; eski_komut <= 0;
            // gürültü ve gecikmeli gönderim yapan adımlarda satır sonra gönderilir
            if (adim_gonder && adim != 6'd24 && adim != 6'd25 && adim != 6'd42) begin
                satir <= adim_satir; basla <= 1'b1;
                t_onceki <= t_basla; t_basla <= zaman;
            end
            if (adim == 6'd9 || adim == 6'd20 || adim == 6'd21 || adim == 6'd22 || adim == 6'd25) begin kayit_gaz <= gaz; kayit_dir <= dir; end
            if (adim == 6'd27) begin kayit_gaz <= gaz; kayit_dir <= dir; end
            if (adim == 6'd31) bag_dustu <= 1'b0;
            if (adim == 6'd41) gurultu <= 1'b1;            // reset sırasında hat 0
            say <= 1;
        end else begin
            if (!bag) dusuk_sure <= dusuk_sure + 1;
            // tek saatlik reset darbeleri; satırın ilk baytı say = 9..10'da başlar (tb_uart_verici
            // zamanlaması), UART START 12-16, DATA 17-96 saat; 9 baytlık satırda 9. baytın STOP'u 906-915
            if (adim == 6'd44 || adim == 6'd45 || adim == 6'd46)
                rst <= (say == (adim == 6'd44 ? 15 : adim == 6'd45 ? 50 : 910));
            if (~bag & bag_d) dusus_say <= dusus_say + 1;

            // gürültü darbeleri (hat boştayken)
            if (adim == 6'd24) gurultu <= (say >= 100 && say < 104);   // 4 saat < yarım bit (5)
            if (adim == 6'd25) gurultu <= (say >= 100 && say < 108);   // 8 saat > yarım bit
            if (adim == 6'd42 && say == 5 * MS) gurultu <= 1'b0;       // reset bittikten 5 ms sonra hat bırakılır
            if ((adim == 6'd24 || adim == 6'd25 || adim == 6'd42) && say == 3 * MS + (adim == 6'd42 ? 3 * MS : 0)) begin
                satir <= adim_satir; basla <= 1'b1;
            end

            // 10 Hz akış: her 100 ms'de bir satır daha
            if (adim == 6'd31 && say % (100 * MS) == 0 && say < sure && !mesgul) basla <= 1'b1;
            if (adim == 6'd31 && say > 2 * MS && !bag) bag_dustu <= 1'b1;
            // yalnızca bozuk satırlar: her 100 ms'de bir
            if (adim == 6'd35 && say % (100 * MS) == 0 && say < sure && !mesgul) basla <= 1'b1;
            // yeniden bağlanma: eski komut (4095,4095 -> +2500, +2500) bir saat bile görünmemeli
            if (adim == 6'd36 && bag && (gaz == OUT || dir == OUT)) eski_komut <= 1'b1;
            // bekçi sınırı: bağlantının kurulduğu andan 299 ve 301 ms sonra
            if (adim == 6'd37 && zaman == son_yukselis + 299 * MS) b299 <= bag;
            if (adim == 6'd37 && zaman == son_yukselis + 301 * MS) b301 <= bag;
            // aynı satır tam T (adım 39) ve T + 1 (adım 40) saat sonra yeniden gönderilir
            if (adim == 6'd39 && zaman == t_basla + T)     begin satir <= "2048,4095\n"; basla <= 1'b1; t_onceki <= t_basla; t_basla <= zaman; end
            if (adim == 6'd40 && zaman == t_basla + T + 1) begin satir <= "2048,4095\n"; basla <= 1'b1; t_onceki <= t_basla; t_basla <= zaman; end

            if (say == sure) begin
                case (adim)
                    6'd0:  ok = gaz == 0 && dir == 0 && !bag;
                    6'd1:  ok = gaz == 0 && dir == 0 && !bag;
                    6'd2:  ok = gaz == 0 && dir == 0 && bag;
                    6'd3:  ok = gaz == OUT && dir == 0 && bag;
                    6'd4:  ok = gaz == -OUT && dir == 0;
                    6'd5:  ok = gaz == 0 && dir == -OUT;
                    6'd6:  ok = gaz == 0 && dir == OUT;
                    6'd7:  ok = gaz == 0 && dir == 0 && bag;
                    6'd8:  ok = yakin(gaz, ref_joy(1000)) && yakin(dir, ref_joy(3000)) &&
                                yakin(inv_gaz, ref_joy(4095 - 1000)) && yakin(inv_dir, ref_joy(4095 - 3000));
                    6'd9, 6'd10, 6'd11, 6'd12, 6'd13, 6'd14, 6'd15, 6'd16, 6'd17, 6'd18:
                           ok = gaz == kayit_gaz && dir == kayit_dir && bag;
                    6'd19: ok = gaz == OUT && dir == 0 && bag;
                    6'd20, 6'd21, 6'd22:
                           ok = gaz == kayit_gaz && dir == kayit_dir && bag;
                    6'd23: ok = yakin(gaz, ref_joy(1000)) && yakin(dir, ref_joy(3000));
                    6'd24: ok = gaz == OUT && dir == 0;
                    6'd25: ok = gaz == kayit_gaz && dir == kayit_dir;
                    6'd26: ok = yakin(gaz, ref_joy(1000)) && yakin(dir, ref_joy(3000));
                    6'd27: ok = gaz == kayit_gaz && dir == kayit_dir && bag;
                    6'd28: ok = gaz == OUT && dir == 0;
                    6'd29: ok = gaz == -1 && dir == 0 && ref_joy(1847) == -1 && ref_joy(2248) == 0;
                    6'd30: ok = gaz == 1 && dir == 0 && ref_joy(2249) == 1 && ref_joy(1848) == 0;
                    6'd31: ok = !bag_dustu && bag && yakin(gaz, ref_joy(3500));
                    6'd32: ok = bag && gaz > 0;
                    6'd33: ok = !bag && gaz == 0 && dir == 0;
                    6'd34: ok = bag && gaz == OUT && dir == OUT;
                    6'd35: ok = !bag && gaz == 0 && dir == 0 && dusus_say == 1;
                    6'd36: ok = bag && gaz == -OUT && dir == 0 && !eski_komut;
                    6'd37: ok = !bag && son_dusus - son_yukselis == T && b299 && !b301;
                    6'd39: ok = bag && dusus_say == 0 && gaz == OUT;
                    6'd40: ok = bag && dusus_say == 1 && dusuk_sure == 1 && gaz == OUT;
                    6'd41: ok = !bag && gaz == 0 && dir == 0;
                    6'd42: ok = !bag && gaz == 0 && dir == 0;
                    6'd43: ok = bag && gaz == OUT && dir == 0;
                    6'd44, 6'd45, 6'd46, 6'd47: ok = !bag && gaz == 0 && dir == 0;
                    6'd48: ok = bag && gaz == OUT && dir == 0;
                    default: ok = 1'b1;
                endcase

                if (kontrol) begin
                    no = no + 1;
                    case (adim)
                        6'd0:  $display("%s %2d. Reset: baglanti yok, hizlar 0", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd1:  $display("%s %2d. Acilis bos satiri \"\\n\": baglanti kurulmadi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd2:  $display("%s %2d. \"2048,2048\" ortada -> gaz=%0d dir=%0d bag=%b", ok ? "[GECTI]" : "[KALDI]", no, gaz, dir, bag);
                        6'd3:  $display("%s %2d. \"2048,4095\" tam ileri -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz, dir);
                        6'd4:  $display("%s %2d. \"2048,0\" tam geri -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz, dir);
                        6'd5:  $display("%s %2d. \"0,2048\" tam sol -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz, dir);
                        6'd6:  $display("%s %2d. \"4095,2048\" tam sag -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz, dir);
                        6'd7:  $display("%s %2d. \"2200,1900\" olu bolge -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz, dir);
                        6'd8:  $display("%s %2d. \"3000,1000\\r\" ara deger -> gaz=%0d dir=%0d (referans %0d %0d); INVERT gaz=%0d dir=%0d (referans %0d %0d)", ok ? "[GECTI]" : "[KALDI]", no, gaz, dir, ref_joy(1000), ref_joy(3000), inv_gaz, inv_dir, ref_joy(3095), ref_joy(1095));
                        6'd9:  $display("%s %2d. \"12345,2048\" 5 hane: atildi (cikis degismedi)", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd10: $display("%s %2d. \"20a8,2048\" harf: atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd11: $display("%s %2d. \"2048,,2048\" cift virgul: atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd12: $display("%s %2d. \",2048\" bos x: atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd13: $display("%s %2d. \"5000,1\" 4095'ten buyuk: atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd14: $display("%s %2d. \"1,2,3\" uc alan: atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd15: $display("%s %2d. \"00001,2048\" 5 hane ama degeri kucuk: atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd16: $display("%s %2d. \"2048,\" bos y: atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd17: $display("%s %2d. Satir sonu (\\n) cerceve hatali: satir atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd18: $display("%s %2d. Satir sonu kaybolunca sonraki satirla birlesti, o da atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd19: $display("%s %2d. Bozuk satirlardan sonra toparlanma -> gaz=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz);
                        6'd20: $display("%s %2d. X alaninda cerceve hatasi (\"3000\" -> \"000\" olurdu): satir atildi, gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz, dir);
                        6'd21: $display("%s %2d. Y alaninda cerceve hatasi (\"1000\" -> \"000\" olurdu): satir atildi, gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz, dir);
                        6'd22: $display("%s %2d. Virgulde cerceve hatasi: satir atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd23: $display("%s %2d. Hatali satirdan sonra gecerli satir kabul edildi -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz, dir);
                        6'd24: $display("%s %2d. Sahte baslangic biti (4 saat < yarim bit): bayt olusmadi, sonraki satir kabul", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd25: $display("%s %2d. Yarim bitten uzun gurultu (8 saat): cop bayt satiri bozdu, satir atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd26: $display("%s %2d. Gurultuden sonra toparlanma -> gaz=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz);
                        6'd27: $display("%s %2d. Art arda bos ve hatali satirlar (\"\\r\", \",\", \"ab\", \"1,a\", \",,\"): hicbiri kabul edilmedi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd28: $display("%s %2d. Ardindan gecerli satir kabul edildi -> gaz=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz);
                        6'd29: $display("%s %2d. Olu bolge siniri \"2248,1847\": dir=%0d (mag 200) gaz=%0d (mag 201)", ok ? "[GECTI]" : "[KALDI]", no, dir, gaz);
                        6'd30: $display("%s %2d. Olu bolge siniri \"1848,2249\": dir=%0d (mag 200) gaz=%0d (mag 201)", ok ? "[GECTI]" : "[KALDI]", no, dir, gaz);
                        6'd31: $display("%s %2d. 10 Hz akis (8 satir, 800 ms): baglanti hic dusmedi, gaz=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz);
                        6'd32: $display("%s %2d. Son satirdan 250 ms sonra: hala bagli (bekci 300 ms)", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd33: $display("%s %2d. Son satirdan 310 ms sonra: baglanti_var 0, hizlar 0 (arac durur)", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd34: $display("%s %2d. Kumanda geri geldi \"4095,4095\" -> gaz=%0d dir=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz, dir);
                        6'd35: $display("%s %2d. Yalnizca bozuk satirlar (4 x 100 ms): bekci yenilenmedi, baglanti dustu, hizlar 0", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd36: $display("%s %2d. Yeniden baglanma \"2048,0\": eski komut (+2500) bir saat bile gorunmedi, gaz=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz);
                        6'd37: $display("%s %2d. Bekci siniri: baglanti %0d saat acik kaldi (beklenen %0d = 300,000 ms); 299 ms'de bag=%b, 301 ms'de bag=%b", ok ? "[GECTI]" : "[KALDI]", no, son_dusus - son_yukselis, T, b299, b301);
                        6'd39: $display("%s %2d. Yeni satirin cmd_valid'i tam zaman asimi saatinde: oncelikli, baglanti hic dusmedi (%0d dusus)", ok ? "[GECTI]" : "[KALDI]", no, dusus_say);
                        6'd40: $display("%s %2d. Yeni satir zaman asimindan 1 saat sonra: baglanti tam %0d saat dustu, sonra geri geldi", ok ? "[GECTI]" : "[KALDI]", no, dusuk_sure);
                        6'd41: $display("%s %2d. Hat 0'a cekiliyken calisirken reset: baglanti yok, hizlar 0", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd42: $display("%s %2d. Hat 5 ms daha 0 kaldi, sonra resetten sonraki ilk satir atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd43: $display("%s %2d. Ikinci satir islendi -> gaz=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz);
                        6'd44: $display("%s %2d. Bayt alinirken reset (UART START durumunda): baglanti yok, hizlar 0", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd45: $display("%s %2d. Bayt alinirken reset (UART DATA durumunda): baglanti yok, hizlar 0", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd46: $display("%s %2d. Reset UART STOP ve cozucu Y_OKU durumundayken: yarim satir komut uretmedi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd47: $display("%s %2d. Bu resetten sonraki ilk satir da atildi", ok ? "[GECTI]" : "[KALDI]", no);
                        6'd48: $display("%s %2d. Sonraki satir islendi -> gaz=%0d", ok ? "[GECTI]" : "[KALDI]", no, gaz);
                        default: ;
                    endcase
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
                say  <= 0;
            end else
                say <= say + 1;
        end
    end

    initial bitti = 1'b0;

endmodule
