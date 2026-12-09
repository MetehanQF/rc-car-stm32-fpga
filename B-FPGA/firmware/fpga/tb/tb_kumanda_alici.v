// =============================================================================
// tb_kumanda_alici.v  —  kumanda_alici için kendi kendini kontrol eden testbench
//
// Kurallara uygun olarak simülasyonda küçük CLK_HZ kullanılır:
//   CLK_HZ = 1_152_000  -> 115200 baud'da bit başına tam 10 saat.
//   Bekçi süresi yine gerçek 300 ms (CLK_HZ'den hesaplanır).
//
// Çalıştırma (Icarus):
//   iverilog -g2001 -o sim.out sim/tb_kumanda_alici.v rtl/*.v
//   vvp sim.out          (dalga: gtkwave tb_kumanda_alici.vcd)
// =============================================================================
`timescale 1ns/1ps

module tb_kumanda_alici;

    // ---------------- Parametreler ----------------
    localparam CLK_HZ     = 1_152_000;
    localparam BAUD       = 115_200;
    localparam TIMEOUT_MS = 300;
    localparam OUT_MAX    = 2500;
    localparam TOL        = 5;        // "≈" toleransı

    localparam real CLK_YARIM_NS = 1.0e9 / CLK_HZ / 2.0;
    localparam real BIT_NS       = 1.0e9 / BAUD;
    localparam real MS_NS        = 1.0e6;

    // ---------------- Sinyaller ----------------
    reg clk = 1'b0;
    reg rst = 1'b1;
    reg rx  = 1'b1;               // UART boşta 1

    always #(CLK_YARIM_NS) clk = ~clk;

    wire signed [15:0] bt_gaz, bt_direksiyon;
    wire               baglanti_var;

    // INVERT kontrolü için ikinci örnek (aynı hatta bağlı)
    wire signed [15:0] inv_gaz, inv_direksiyon;
    wire               inv_baglanti;

    // ---------------- Test edilen modüller ----------------
    kumanda_alici #(
        .CLK_HZ(CLK_HZ), .BAUD(BAUD), .TIMEOUT_MS(TIMEOUT_MS),
        .CENTER(2048), .DEADZONE(200), .OUT_MAX(OUT_MAX),
        .INVERT_X(0), .INVERT_Y(0)
    ) dut (
        .clk(clk), .rst(rst), .uart_rx(rx),
        .bt_gaz(bt_gaz), .bt_direksiyon(bt_direksiyon), .baglanti_var(baglanti_var)
    );

    kumanda_alici #(
        .CLK_HZ(CLK_HZ), .BAUD(BAUD), .TIMEOUT_MS(TIMEOUT_MS),
        .CENTER(2048), .DEADZONE(200), .OUT_MAX(OUT_MAX),
        .INVERT_X(1), .INVERT_Y(1)
    ) dut_inv (
        .clk(clk), .rst(rst), .uart_rx(rx),
        .bt_gaz(inv_gaz), .bt_direksiyon(inv_direksiyon), .baglanti_var(inv_baglanti)
    );

    // ---------------- Sayaçlar ----------------
    integer hata      = 0;
    integer test_no   = 0;
    integer komut_say = 0;
    reg     izle      = 1'b0;    // 1 iken baglanti_var düşerse hata

    always @(posedge clk) if (dut.cmd_valid) komut_say = komut_say + 1;

    always @(negedge baglanti_var)
        if (izle) begin
            $display("  HATA: komutlar 10 Hz gelirken baglanti_var düştü (t=%0t)", $time);
            hata = hata + 1;
        end

    // ---------------- Görevler ----------------
    // Bir byte'ı 8N1 olarak gönder
    task bayt_gonder(input [7:0] b);
        integer i;
        begin
            rx = 1'b0; #(BIT_NS);                       // start
            for (i = 0; i < 8; i = i + 1) begin
                rx = b[i]; #(BIT_NS);                   // LSB önce
            end
            rx = 1'b1; #(BIT_NS);                       // stop
        end
    endtask

    // Bir metni gönder (Verilog string'i sağa yaslı, baştaki 0 byte'lar atlanır)
    task satir_gonder(input [8*16-1:0] s);
        integer i;
        begin
            for (i = 15; i >= 0; i = i - 1)
                if (s[8*i +: 8] != 8'h00) bayt_gonder(s[8*i +: 8]);
            #(2 * BIT_NS);                              // işlenmesi için bekle
        end
    endtask

    function integer mutlak(input integer v);
        mutlak = (v < 0) ? -v : v;
    endfunction

    // Çıkışları beklenenle karşılaştır
    task kontrol(input integer gaz_bek, input integer dir_bek,
                 input bag_bek, input [8*40-1:0] aciklama);
        begin
            test_no = test_no + 1;
            if (mutlak(bt_gaz - gaz_bek) <= TOL &&
                mutlak(bt_direksiyon - dir_bek) <= TOL &&
                baglanti_var === bag_bek)
                $display("[GECTI] %0d. %0s -> gaz=%0d dir=%0d bag=%b",
                         test_no, aciklama, bt_gaz, bt_direksiyon, baglanti_var);
            else begin
                $display("[KALDI] %0d. %0s -> gaz=%0d dir=%0d bag=%b  (beklenen gaz=%0d dir=%0d bag=%b)",
                         test_no, aciklama, bt_gaz, bt_direksiyon, baglanti_var,
                         gaz_bek, dir_bek, bag_bek);
                hata = hata + 1;
            end
        end
    endtask

    // Ara değer kontrolü: yön (+1 / -1 / 0) ve |hiz| <= OUT_MAX, baglanti_var = 1
    task aralik_kontrol(input signed [15:0] gaz, input signed [15:0] dir,
                        input integer gaz_yon, input integer dir_yon,
                        input [8*40-1:0] aciklama);
        reg ok;
        begin
            test_no = test_no + 1;
            ok = baglanti_var;
            if (gaz_yon > 0) ok = ok && (gaz > 0) && (gaz < OUT_MAX);
            if (gaz_yon < 0) ok = ok && (gaz < 0) && (gaz > -OUT_MAX);
            if (gaz_yon == 0) ok = ok && (gaz == 0);
            if (dir_yon > 0) ok = ok && (dir > 0) && (dir < OUT_MAX);
            if (dir_yon < 0) ok = ok && (dir < 0) && (dir > -OUT_MAX);
            if (dir_yon == 0) ok = ok && (dir == 0);
            if (ok) $display("[GECTI] %0d. %0s -> gaz=%0d dir=%0d", test_no, aciklama, gaz, dir);
            else begin
                $display("[KALDI] %0d. %0s -> gaz=%0d dir=%0d bag=%b", test_no, aciklama, gaz, dir, baglanti_var);
                hata = hata + 1;
            end
        end
    endtask

    // ---------------- Test senaryosu ----------------
    integer once, k;
    integer kayit_gaz, kayit_dir;

    initial begin
        $dumpfile("tb_kumanda_alici.vcd");
        $dumpvars(0, tb_kumanda_alici);

        // Reset
        repeat (5) @(posedge clk);
        rst = 1'b0;
        repeat (5) @(posedge clk);
        kontrol(0, 0, 1'b0, "Reset sonrasi: baglanti yok, hiz 0");

        // cmd_parser açılıştan sonraki ilk satırı bilerek atar (yarım satır
        // motora gitmesin diye). Bu yüzden önce boş bir satır gönderilir.
        satir_gonder("\n");
        kontrol(0, 0, 1'b0, "Acilis bos satiri: komut sayilmadi");

        $display("--- Gecerli satirlar ---");
        satir_gonder("2048,2048\n");  kontrol(0, 0, 1'b1, "\"2048,2048\" (bosta)");
        satir_gonder("2048,4095\n");  kontrol( OUT_MAX, 0, 1'b1, "\"2048,4095\" tam ileri");
        satir_gonder("2048,0\n");     kontrol(-OUT_MAX, 0, 1'b1, "\"2048,0\" tam geri");
        satir_gonder("0,2048\n");     kontrol(0, -OUT_MAX, 1'b1, "\"0,2048\" tam sol");
        satir_gonder("4095,2048\n");  kontrol(0,  OUT_MAX, 1'b1, "\"4095,2048\" tam sag");
        satir_gonder("2200,1900\n");  kontrol(0, 0, 1'b1, "\"2200,1900\" olu bolge");
        satir_gonder("3000,1000\015\n"); // \r yok sayılmalı
        aralik_kontrol(bt_gaz, bt_direksiyon, -1, +1, "\"3000,1000\\r\" geri+sag ara deger");
        kayit_gaz = bt_gaz; kayit_dir = bt_direksiyon;

        // INVERT örneği: aynı satır ters yönde çıkmalı
        aralik_kontrol(inv_gaz, inv_direksiyon, +1, -1, "INVERT_X=1, INVERT_Y=1 ters yon");

        $display("--- Bozuk satirlar atilmali (cikis onceki degerde kalmali) ---");
        once = komut_say;
        satir_gonder("12345,2048\n"); kontrol(kayit_gaz, kayit_dir, 1'b1, "\"12345,2048\" atildi");
        satir_gonder("20a8,2048\n");  kontrol(kayit_gaz, kayit_dir, 1'b1, "\"20a8,2048\" atildi");
        satir_gonder("2048,,2048\n"); kontrol(kayit_gaz, kayit_dir, 1'b1, "\"2048,,2048\" atildi");
        satir_gonder(",2048\n");      kontrol(kayit_gaz, kayit_dir, 1'b1, "\",2048\" atildi");
        test_no = test_no + 1;
        if (komut_say == once)
            $display("[GECTI] %0d. Bozuk satirlarda cmd_valid hic gelmedi", test_no);
        else begin
            $display("[KALDI] %0d. Bozuk satirlarda %0d cmd_valid geldi", test_no, komut_say - once);
            hata = hata + 1;
        end
        satir_gonder("2048,4095\n");  kontrol(OUT_MAX, 0, 1'b1, "Bozuk satirdan sonra toparlanma");

        $display("--- Bekci: kumanda 10 Hz gonderirken baglanti kopmamali ---");
        izle = 1'b1;
        for (k = 0; k < 8; k = k + 1) begin
            #(100 * MS_NS);
            satir_gonder("2048,3500\n");
        end
        izle = 1'b0;
        aralik_kontrol(bt_gaz, bt_direksiyon, +1, 0, "8 x 100 ms sonra hala bagli");
        kayit_gaz = bt_gaz;

        $display("--- Bekci: kumanda susarsa arac durmali ---");
        #(250 * MS_NS);
        kontrol(kayit_gaz, 0, 1'b1, "250 ms sessizlik: henuz bagli");
        #(60 * MS_NS);
        kontrol(0, 0, 1'b0, "310 ms sessizlik: baglanti yok, hiz 0");

        satir_gonder("4095,4095\n");
        kontrol(OUT_MAX, OUT_MAX, 1'b1, "Kumanda geri geldi");

        // Reset çıkışları sıfırlamalı
        rst = 1'b1; repeat (3) @(posedge clk); rst = 1'b0; repeat (2) @(posedge clk);
        kontrol(0, 0, 1'b0, "Calisirken reset");

        // Resetten sonra ilk satır yine atılmalı, ikincisi işlenmeli
        satir_gonder("4095,4095\n");
        kontrol(0, 0, 1'b0, "Reset sonrasi ilk satir atildi");
        satir_gonder("2048,4095\n");
        kontrol(OUT_MAX, 0, 1'b1, "Reset sonrasi ikinci satir islendi");

        $display("==============================================");
        if (hata == 0) $display("SONUC: TUM TESTLER GECTI (%0d test)", test_no);
        else           $display("SONUC: %0d HATA", hata);
        $display("==============================================");
        $finish;
    end

endmodule
