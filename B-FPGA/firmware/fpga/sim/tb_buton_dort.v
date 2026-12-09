// =============================================================================
// tb_buton_dort.v — sunum için gösterim: dört yön butonu sırayla titreşimli basılır
//
// CLK_HZ = 50 000 verilir: 1 ms = 50 saat, 20 ms debounce = 1000 saat.
// Her buton: 5 ms titreşim -> 55 ms basılı -> 5 ms titreşimli bırakma -> 45 ms bırakık.
// Sonda İLERİ + GERİ birlikte 60 ms basılır (çakışma kuralı: ikisi de 0 kalmalı).
// Kontroller: her yön çıkışı tam bir kez yükselip bir kez düşer; çakışmada 0 kalır.
// =============================================================================
`timescale 1ns/1ps

module tb_buton_dort
`ifdef CXXRTL
    (input wire clk, output reg bitti);
`else
    ;
    reg clk = 1'b0;
    reg bitti;
    always #10 clk = ~clk;
`endif

    localparam CLK_HZ = 50_000;
    localparam MS     = CLK_HZ / 1000;          // 50 saat
    localparam BAS    = 20 * MS;                // ilk bekleme
    localparam DILIM  = 110 * MS;               // buton başına süre
    localparam CAK    = BAS + 4 * DILIM;        // çakışma bölümü başlangıcı
    localparam SON    = CAK + 100 * MS;

    reg        rst = 1'b1;
    reg [31:0] t   = 32'd0;
    initial bitti = 1'b0;

    // Buton b için basılı mı (1 = basılı); 0,5 ms'lik dilimlerle titreşim
    function basili;
        input [31:0] u;
        begin
            if (u < 5 * MS)        basili = ((u / 25) % 2) == 0;
            else if (u < 60 * MS)  basili = 1'b1;
            else if (u < 65 * MS)  basili = ((u / 25) % 2) == 1;
            else                   basili = 1'b0;
        end
    endfunction

    wire [31:0] u0 = t - BAS, u1 = t - (BAS + DILIM), u2 = t - (BAS + 2 * DILIM), u3 = t - (BAS + 3 * DILIM);
    wire [31:0] uc = t - CAK;
    wire b0 = (t >= BAS && t < BAS + DILIM) && basili(u0);
    wire b1 = (t >= BAS + DILIM && t < BAS + 2 * DILIM) && basili(u1);
    wire b2 = (t >= BAS + 2 * DILIM && t < BAS + 3 * DILIM) && basili(u2);
    wire b3 = (t >= BAS + 3 * DILIM && t < CAK) && basili(u3);
    wire bc = (t >= CAK && uc < 60 * MS);

    wire btn_ileri_n = !(b0 || bc);
    wire btn_geri_n  = !(b1 || bc);
    wire btn_sol_n   = !b2;
    wire btn_sag_n   = !b3;

    wire ileri, geri, sol, sag, buton_basili, korna, korna_ses;
    wire [1:0] hiz;

    buton_giris #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(20)) dut (
        .clk(clk), .rst(rst),
        .btn_ileri_n(btn_ileri_n), .btn_geri_n(btn_geri_n),
        .btn_sol_n(btn_sol_n), .btn_sag_n(btn_sag_n),
        .btn_ek1_n(1'b1), .btn_ek2_n(1'b1),
        .ileri(ileri), .geri(geri), .sol(sol), .sag(sag), .buton_basili(buton_basili),
        .korna(korna), .korna_ses(korna_ses), .hiz(hiz)
    );

    reg ileri_d = 0, geri_d = 0, sol_d = 0, sag_d = 0;
    reg [7:0] k_il = 0, k_ge = 0, k_so = 0, k_sa = 0;
    reg       cak_ok = 1'b1, cak_bb = 1'b0;

    always @(posedge clk) begin
        t <= t + 1;
        if (t == 3) rst <= 1'b0;
        ileri_d <= ileri; geri_d <= geri; sol_d <= sol; sag_d <= sag;
        if (ileri != ileri_d) k_il <= k_il + 1;
        if (geri  != geri_d)  k_ge <= k_ge + 1;
        if (sol   != sol_d)   k_so <= k_so + 1;
        if (sag   != sag_d)   k_sa <= k_sa + 1;
        if (t >= CAK && (ileri || geri)) cak_ok <= 1'b0;
        if (t == CAK + 50 * MS) cak_bb <= buton_basili;
        if (t == SON) begin
            $display("ileri %0d, geri %0d, sol %0d, sag %0d kenar (beklenen 2)", k_il, k_ge, k_so, k_sa);
            $display("cakisma: ileri/geri 0 kaldi = %0d, buton_basili = %0d", cak_ok, cak_bb);
            if (k_il == 2 && k_ge == 2 && k_so == 2 && k_sa == 2 && cak_ok && cak_bb)
                $display("SONUC: TUM TESTLER GECTI");
            else
                $display("SONUC: [KALDI]");
            bitti <= 1'b1;
`ifndef CXXRTL
            $finish;
`endif
        end
    end
endmodule
