`timescale 1ns/1ps
// =============================================================================
// surus_secici.v  -  Komut kaynagini secer, iki motorun hizini hesaplar
// -----------------------------------------------------------------------------
// Oncelik:
//   buton_basili = 1            -> mod = 1 (butonlar)
//   degilse baglanti_var = 1    -> mod = 2 (Bluetooth)
//   ikisi de yoksa              -> mod = 0, iki hiz da 0
//
// Buton modu:
//   gaz        = ileri ? +BUTON_HIZ   : geri ? -BUTON_HIZ   : 0
//   direksiyon = sag   ? +BUTON_DONUS : sol  ? -BUTON_DONUS : 0
// Bluetooth modu:
//   gaz = bt_gaz, direksiyon = bt_direksiyon
//
// Karistirma diff_mixer ile: sol = gaz + dir, sag = gaz - dir, +-HIZ_SINIR.
// Cikislar kayitlidir (1 saat gecikme).
// =============================================================================
module surus_secici #(
    parameter HIZ_SINIR   = 750,   // %30 (PWM periyodu 2500)
    parameter BUTON_HIZ   = 750,
    parameter BUTON_DONUS = 500
)(
    input  wire               clk,
    input  wire               rst,
    // butonlar (debounce edilmis, aktif-yuksek)
    input  wire               ileri,
    input  wire               geri,
    input  wire               sol,
    input  wire               sag,
    input  wire               buton_basili,
    // Bluetooth
    input  wire signed [15:0] bt_gaz,
    input  wire signed [15:0] bt_direksiyon,
    input  wire               baglanti_var,
    // cikislar
    output reg  signed [15:0] sol_hiz,
    output reg  signed [15:0] sag_hiz,
    output reg         [1:0]  mod
);
    localparam [1:0] MOD_YOK = 2'd0, MOD_BUTON = 2'd1, MOD_BT = 2'd2;

    localparam signed [15:0] B_HIZ   = BUTON_HIZ;
    localparam signed [15:0] B_DONUS = BUTON_DONUS;

    reg        [1:0]  mod_c;
    reg signed [15:0] gaz, direksiyon;

    always @* begin
        if (buton_basili) begin
            mod_c      = MOD_BUTON;
            gaz        = ileri ? B_HIZ   : (geri ? -B_HIZ   : 16'sd0);
            direksiyon = sag   ? B_DONUS : (sol  ? -B_DONUS : 16'sd0);
        end else if (baglanti_var) begin
            mod_c      = MOD_BT;
            gaz        = bt_gaz;
            direksiyon = bt_direksiyon;
        end else begin
            mod_c      = MOD_YOK;
            gaz        = 16'sd0;
            direksiyon = 16'sd0;
        end
    end

    wire signed [15:0] sol_c, sag_c;

    diff_mixer #(.HIZ_SINIR(HIZ_SINIR)) u_mixer (
        .gaz        (gaz),
        .direksiyon (direksiyon),
        .sol_hiz    (sol_c),
        .sag_hiz    (sag_c)
    );

    always @(posedge clk) begin
        if (rst) begin
            sol_hiz <= 16'sd0;
            sag_hiz <= 16'sd0;
            mod     <= MOD_YOK;
        end else begin
            sol_hiz <= sol_c;
            sag_hiz <= sag_c;
            mod     <= mod_c;
        end
    end
endmodule
