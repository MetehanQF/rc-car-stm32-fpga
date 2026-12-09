// =============================================================================
// tb_surus_secici.v — surus_secici + diff_mixer (Kişi 1) için tablo tabanlı,
// kendi kendini kontrol eden testbench. Her satır: girişler -> beklenen
// sol_hiz / sag_hiz / mod. Çıkış kayıtlı olduğu için 2 saat sonra okunur.
// Parametreler görevdeki ilk test değerleri: HIZ_SINIR 750, BUTON 750 / 500.
// =============================================================================
`timescale 1ns/1ps

module tb_surus_secici
`ifdef CXXRTL
    (input wire clk, output reg bitti);
`else
    ;
    reg clk = 1'b0;
    reg bitti;
    always #10 clk = ~clk;
`endif

    reg rst = 1'b1;
    reg ileri = 0, geri = 0, sol = 0, sag = 0, buton_basili = 0, baglanti_var = 0;
    reg signed [15:0] bt_gaz = 0, bt_direksiyon = 0;
    wire signed [15:0] sol_hiz, sag_hiz;
    wire        [1:0]  mod;

    surus_secici #(.HIZ_SINIR(750), .BUTON_HIZ(750), .BUTON_DONUS(500)) dut (
        .clk(clk), .rst(rst),
        .ileri(ileri), .geri(geri), .sol(sol), .sag(sag), .buton_basili(buton_basili),
        .bt_gaz(bt_gaz), .bt_direksiyon(bt_direksiyon), .baglanti_var(baglanti_var),
        .sol_hiz(sol_hiz), .sag_hiz(sag_hiz), .mod(mod));

    // ---------------- Test tablosu ----------------
    localparam SATIR = 20;
    reg [4:0] no = 0;
    reg [1:0] faz = 0;                       // 0: girişleri ver, 1-2: bekle, 3: kontrol
    reg signed [15:0] bek_sol, bek_sag;
    reg        [1:0]  bek_mod;
    reg        [8*32-1:0] ad;

    // girişler: {ileri, geri, sol, sag, buton_basili, baglanti_var}, bt_gaz, bt_dir
    reg [5:0] g;
    reg signed [15:0] g_gaz, g_dir;
    always @* begin
        g = 6'b000000; g_gaz = 0; g_dir = 0;
        case (no)
            //                                       i g s r b c            bek_sol bek_sag mod
            5'd0:  begin ad = "hicbiri";               g = 6'b000000;                          bek_sol =    0; bek_sag =    0; bek_mod = 0; end
            5'd1:  begin ad = "ileri";                 g = 6'b100010;                          bek_sol =  750; bek_sag =  750; bek_mod = 1; end
            5'd2:  begin ad = "geri";                  g = 6'b010010;                          bek_sol = -750; bek_sag = -750; bek_mod = 1; end
            5'd3:  begin ad = "sol (yerinde)";         g = 6'b001010;                          bek_sol = -500; bek_sag =  500; bek_mod = 1; end
            5'd4:  begin ad = "sag (yerinde)";         g = 6'b000110;                          bek_sol =  500; bek_sag = -500; bek_mod = 1; end
            5'd5:  begin ad = "ileri+sag";             g = 6'b100110;                          bek_sol =  750; bek_sag =  250; bek_mod = 1; end
            5'd6:  begin ad = "ileri+sol";             g = 6'b101010;                          bek_sol =  250; bek_sag =  750; bek_mod = 1; end
            5'd7:  begin ad = "geri+sag";              g = 6'b010110;                          bek_sol = -250; bek_sag = -750; bek_mod = 1; end
            5'd8:  begin ad = "geri+sol";              g = 6'b011010;                          bek_sol = -750; bek_sag = -250; bek_mod = 1; end
            5'd9:  begin ad = "tel ileri";             g = 6'b000001; g_gaz =  300;            bek_sol =  300; bek_sag =  300; bek_mod = 2; end
            5'd10: begin ad = "tel ileri+sag";         g = 6'b000001; g_gaz =  300; g_dir = 100; bek_sol = 400; bek_sag = 200; bek_mod = 2; end
            5'd11: begin ad = "tel sinira takilir";    g = 6'b000001; g_gaz =  700; g_dir = 400; bek_sol = 750; bek_sag = 300; bek_mod = 2; end
            5'd12: begin ad = "tel geri sinir";        g = 6'b000001; g_gaz = -700; g_dir = 400; bek_sol = -300; bek_sag = -750; bek_mod = 2; end
            5'd13: begin ad = "tel tam ileri (2500)";  g = 6'b000001; g_gaz = 2500;            bek_sol =  750; bek_sag =  750; bek_mod = 2; end
            5'd14: begin ad = "tel tam sag (yerinde)"; g = 6'b000001; g_dir = 2500;            bek_sol =  750; bek_sag = -750; bek_mod = 2; end
            5'd15: begin ad = "buton varken tel";      g = 6'b100011; g_gaz = -500; g_dir = 200; bek_sol = 750; bek_sag = 750; bek_mod = 1; end
            5'd16: begin ad = "tel kopuk";             g = 6'b000000; g_gaz =  300; g_dir = 100; bek_sol =   0; bek_sag =   0; bek_mod = 0; end
            5'd17: begin ad = "yon var ama basili=0";  g = 6'b100000;                          bek_sol =    0; bek_sag =    0; bek_mod = 0; end
            5'd18: begin ad = "tel olu bolge (0,0)";   g = 6'b000001;                          bek_sol =    0; bek_sag =    0; bek_mod = 2; end
            default: begin ad = "hicbiri (son)";       g = 6'b000000;                          bek_sol =    0; bek_sag =    0; bek_mod = 0; end
        endcase
    end

    reg [7:0] hata = 0, gecti = 0;
    reg [3:0] reset_say = 0;
    reg       ok;

    always @(posedge clk) begin
        if (reset_say != 4'd4) begin
            reset_say <= reset_say + 1;
            if (reset_say == 4'd3) rst <= 1'b0;
        end else begin
            faz <= faz + 1;
            if (faz == 2'd0)
                {ileri, geri, sol, sag, buton_basili, baglanti_var, bt_gaz, bt_direksiyon} <= {g, g_gaz, g_dir};
            if (faz == 2'd3) begin
                ok = sol_hiz == bek_sol && sag_hiz == bek_sag && mod == bek_mod;
                $display("%s %2d. %-22s sol=%5d sag=%5d mod=%0d  (beklenen %5d %5d %0d)",
                         ok ? "[GECTI]" : "[KALDI]", no + 5'd1, ad, sol_hiz, sag_hiz, mod, bek_sol, bek_sag, bek_mod);
                if (ok) gecti <= gecti + 1; else hata <= hata + 1;
                if (no == SATIR - 1) begin
                    if (hata == 0 && ok) $display("SONUC: TUM TESTLER GECTI (%0d test)", gecti + 1);
                    else                 $display("SONUC: %0d HATA", hata + !ok);
                    bitti <= 1'b1;
`ifndef CXXRTL
                    $finish;
`endif
                end
                no <= no + 1;
            end
        end
    end

    initial bitti = 1'b0;

endmodule
