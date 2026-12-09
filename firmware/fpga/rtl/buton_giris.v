module buton_giris #(
    parameter CLK_HZ      = 50000000,
    parameter DEBOUNCE_MS = 20
)(
    input wire clk,
    input wire rst,
    // Butonlar (active-low: basinca 0)
    input wire btn_ileri_n,
    input wire btn_geri_n,
    input wire btn_sol_n,
    input wire btn_sag_n,
    input wire btn_ek1_n,   // EK1 = korna
    input wire btn_ek2_n,   // EK2 = hiz
    // Yon cikislari (basili = 1)
    output wire ileri,
    output wire geri,
    output wire sol,
    output wire sag,
    // Dort yonden herhangi biri basiliysa 1
    output wire buton_basili,
    // Korna
    output wire korna,      // aktif buzzer icin: basili tuttukca 1
    output wire korna_ses,  // pasif buzzer icin: basili tuttukca 2 kHz kare dalga
    // Hiz kademesi: 0, 1, 2, 3
    output reg [1:0] hiz
);
    wire ileri_basili;
    wire geri_basili;
    wire sol_basili;
    wire sag_basili;
    wire hiz_basili;

    // Her buton icin titresim temizleme
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d1 (.clk(clk), .rst(rst), .btn_n(btn_ileri_n), .basildi(ileri_basili));
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d2 (.clk(clk), .rst(rst), .btn_n(btn_geri_n),  .basildi(geri_basili));
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d3 (.clk(clk), .rst(rst), .btn_n(btn_sol_n),   .basildi(sol_basili));
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d4 (.clk(clk), .rst(rst), .btn_n(btn_sag_n),   .basildi(sag_basili));
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d5 (.clk(clk), .rst(rst), .btn_n(btn_ek1_n),   .basildi(korna));
    debounce #(.CLK_HZ(CLK_HZ), .DEBOUNCE_MS(DEBOUNCE_MS)) d6 (.clk(clk), .rst(rst), .btn_n(btn_ek2_n),   .basildi(hiz_basili));

    // Ileri ve geri ayni anda basiliysa ikisi de 0
    assign ileri = ileri_basili & ~geri_basili;
    assign geri  = geri_basili  & ~ileri_basili;

    // Sol ve sag ayni anda basiliysa ikisi de 0
    assign sol = sol_basili & ~sag_basili;
    assign sag = sag_basili & ~sol_basili;

    // Dort yon butonundan biri fiziksel olarak basiliysa buton_basili = 1.
    // Celisen cift (ileri+geri, sol+sag) yon cikislarini 0 yapar ama buton_basili
    // 1 kalir: surus_secici buton modunda kalir, arac durur ve telefon kontrolu
    // devralamaz (v2.1; v2.0'da celiskide buton_basili 0 oluyordu).
    assign buton_basili = ileri_basili | geri_basili | sol_basili | sag_basili;

    // Hiz: her basista 1 artar, 3'ten sonra 0'a doner
    reg hiz_onceki;
    always @(posedge clk) begin
        if (rst) begin
            hiz_onceki <= 0;
            hiz <= 0;
        end
        else begin
            hiz_onceki <= hiz_basili;
            if (hiz_basili & ~hiz_onceki) begin   // az once basilmadi, simdi basildi
                hiz <= hiz + 1;                   // 2 bit: 3 + 1 = 0
            end
        end
    end

    // Pasif buzzer icin 2 kHz ses (CLK_HZ / 4000 vurusta bir ters cevir)
    reg [31:0] ses_counter;
    reg ses;
    always @(posedge clk) begin
        if (rst) begin
            ses_counter <= 0;
            ses <= 0;
        end
        else begin
            if (ses_counter == (CLK_HZ / 4000) - 1) begin
                ses_counter <= 0;
                ses <= ~ses;
            end
            else begin
                ses_counter <= ses_counter + 1;
            end
        end
    end
    assign korna_ses = korna & ses;
endmodule

module debounce #(
    parameter CLK_HZ      = 50000000,
    parameter DEBOUNCE_MS = 20
)(
    input wire clk,
    input wire rst,
    // Ham buton (active-low: basinca 0)
    input wire btn_n,
    // Temiz cikis (basili = 1)
    output wire basildi
);
    // Baslangic degerleri = reset degerleri: konfigurasyondan sonraki ilk saatte
    // (POR henuz etkimeden) cikis "basili" gorunmesin (v2.1)
    reg s1 = 1'b1;
    reg s2 = 1'b1;
    reg kararli = 1'b1;
    reg [31:0] counter = 32'd0;

    // Iki flip-flop: butonu saate uyduruyoruz
    always @(posedge clk) begin
        if (rst) begin
            s1 <= 1;
            s2 <= 1;
        end
        else begin
            s1 <= btn_n;
            s2 <= s1;
        end
    end

    // Buton DEBOUNCE_MS (20 ms) boyunca ayni kalirsa kabul et
    always @(posedge clk) begin
        if (rst) begin
            counter <= 0;
            kararli <= 1;
        end
        else begin
            if (s2 == kararli) begin
                counter <= 0;
            end
            else begin
                if (counter == (CLK_HZ / 1000) * DEBOUNCE_MS - 1) begin
                    counter <= 0;
                    kararli <= s2;
                end
                else begin
                    counter <= counter + 1;
                end
            end
        end
    end

    // Ters cevir: basili = 1
    assign basildi = ~kararli;
endmodule
