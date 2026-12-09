// =============================================================================
// tb_surus_secici.v  -  Her giris kombinasyonu icin beklenen
//                       sol_hiz / sag_hiz / mod tablosu (kendini kontrol eder)
// Calistirma: iverilog -o sim tb/tb_surus_secici.v rtl/surus_secici.v rtl/diff_mixer.v && vvp sim
// =============================================================================
`timescale 1ns/1ps
module tb_surus_secici;
    reg clk = 0, rst = 1;
    reg ileri = 0, geri = 0, sol = 0, sag = 0, buton_basili = 0;
    reg signed [15:0] bt_gaz = 0, bt_direksiyon = 0;
    reg baglanti_var = 0;
    wire signed [15:0] sol_hiz, sag_hiz;
    wire [1:0] mod;

    always #10 clk = ~clk;   // 50 MHz

    surus_secici #(.HIZ_SINIR(750), .BUTON_HIZ(750), .BUTON_DONUS(500)) dut (
        .clk(clk), .rst(rst),
        .ileri(ileri), .geri(geri), .sol(sol), .sag(sag), .buton_basili(buton_basili),
        .bt_gaz(bt_gaz), .bt_direksiyon(bt_direksiyon), .baglanti_var(baglanti_var),
        .sol_hiz(sol_hiz), .sag_hiz(sag_hiz), .mod(mod)
    );

    integer hata = 0, test = 0;

    task kontrol(
        input [8*32-1:0] ad,
        input i, g, s, r, bb,
        input signed [15:0] bg, bd,
        input bv,
        input signed [15:0] bek_sol, bek_sag,
        input [1:0] bek_mod
    );
        begin
            ileri = i; geri = g; sol = s; sag = r; buton_basili = bb;
            bt_gaz = bg; bt_direksiyon = bd; baglanti_var = bv;
            @(posedge clk); @(posedge clk); #1;   // cikis kayitli: 1 cevrim gecikme
            test = test + 1;
            if (sol_hiz !== bek_sol || sag_hiz !== bek_sag || mod !== bek_mod) begin
                hata = hata + 1;
                $display("HATA  %-28s sol=%5d sag=%5d mod=%0d  (beklenen %5d %5d %0d)",
                         ad, sol_hiz, sag_hiz, mod, bek_sol, bek_sag, bek_mod);
            end else
                $display("OK    %-28s sol=%5d sag=%5d mod=%0d", ad, sol_hiz, sag_hiz, mod);
        end
    endtask

    initial begin
        repeat (3) @(posedge clk);
        rst = 0;
        //        ad                         i g s r bb  bt_gaz bt_dir bv   sol   sag  mod
        kontrol("hicbiri",                   0,0,0,0,0,     0,    0,  0,     0,    0, 0);
        kontrol("ileri",                     1,0,0,0,1,     0,    0,  0,   750,  750, 1);
        kontrol("geri",                      0,1,0,0,1,     0,    0,  0,  -750, -750, 1);
        kontrol("sol (yerinde)",             0,0,1,0,1,     0,    0,  0,  -500,  500, 1);
        kontrol("sag (yerinde)",             0,0,0,1,1,     0,    0,  0,   500, -500, 1);
        kontrol("ileri+sag",                 1,0,0,1,1,     0,    0,  0,   750,  250, 1);
        kontrol("ileri+sol",                 1,0,1,0,1,     0,    0,  0,   250,  750, 1);
        kontrol("geri+sag",                  0,1,0,1,1,     0,    0,  0,  -250, -750, 1);
        kontrol("geri+sol",                  0,1,1,0,1,     0,    0,  0,  -750, -250, 1);
        kontrol("ileri+geri (ileri oncelik)",1,1,0,0,1,     0,    0,  0,   750,  750, 1);
        kontrol("BT ileri",                  0,0,0,0,0,   300,    0,  1,   300,  300, 2);
        kontrol("BT ileri+sag",              0,0,0,0,0,   300,  100,  1,   400,  200, 2);
        kontrol("BT sinir",                  0,0,0,0,0,   700,  400,  1,   750,  300, 2);
        kontrol("BT geri sinir",             0,0,0,0,0,  -700,  400,  1,  -300, -750, 2);
        kontrol("buton varken BT",           1,0,0,0,1,  -500,  200,  1,   750,  750, 1);
        kontrol("BT kopuk",                  0,0,0,0,0,   300,  100,  0,     0,    0, 0);
        kontrol("hicbiri (son)",             0,0,0,0,0,     0,    0,  0,     0,    0, 0);

        $display("--------------------------------------------");
        if (hata == 0) $display("SONUC: %0d testin hepsi GECTI", test);
        else           $display("SONUC: %0d / %0d test BASARISIZ", hata, test);
        $finish;
    end
endmodule
