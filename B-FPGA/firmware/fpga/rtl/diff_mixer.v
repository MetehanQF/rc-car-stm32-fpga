`timescale 1ns/1ps
// =============================================================================
// diff_mixer.v  -  Diferansiyel surus karistiricisi
//   sol_hiz = gaz + direksiyon
//   sag_hiz = gaz - direksiyon
//   sonuc +-HIZ_SINIR ile sinirlanir (kombinasyonel)
// =============================================================================
module diff_mixer #(
    parameter HIZ_SINIR = 750
)(
    input  wire signed [15:0] gaz,
    input  wire signed [15:0] direksiyon,
    output wire signed [15:0] sol_hiz,
    output wire signed [15:0] sag_hiz
);
    localparam signed [16:0] UST =  HIZ_SINIR;
    localparam signed [16:0] ALT = -HIZ_SINIR;

    // 17 bit: toplama tasmaz
    wire signed [16:0] sol_ham = {gaz[15], gaz} + {direksiyon[15], direksiyon};
    wire signed [16:0] sag_ham = {gaz[15], gaz} - {direksiyon[15], direksiyon};

    function signed [15:0] sinirla(input signed [16:0] x);
        begin
            if (x > UST)      sinirla = UST[15:0];
            else if (x < ALT) sinirla = ALT[15:0];
            else              sinirla = x[15:0];
        end
    endfunction

    assign sol_hiz = sinirla(sol_ham);
    assign sag_hiz = sinirla(sag_ham);
endmodule
