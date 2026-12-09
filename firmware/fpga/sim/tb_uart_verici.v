// =============================================================================
// tb_uart_verici.v — testbench yardımcısı (sentezlenmez): ESP32 gibi bir metin
// satırını 115200 8N1 olarak gönderir. BIT = bir bitin saat sayısı.
//
//   basla    : 1 saatlik darbe; o andaki 'satir' gönderilir
//   satir    : sağa yaslı Verilog metni ("2048,4095\n"); baştaki 0 baytlar atlanır
//   bozuk_no : 0 ise hata yok; k ise satırın k. baytının (1'den başlar) stop biti
//              0 gönderilir (çerçeve hatası). Satırın bayt sayısı verilirse son
//              bayt (\n) bozulur.
//   mesgul   : satır gönderilirken 1; son baytın stop biti bitince 0
// =============================================================================
module tb_uart_verici #(
    parameter BIT = 10
)(
    input  wire             clk,
    input  wire             basla,
    input  wire [8*16-1:0]  satir,
    input  wire [4:0]       bozuk_no,
    output reg              tx = 1'b1,
    output wire             mesgul
);
    localparam BOS = 2'd0, ATLA = 2'd1, GONDER = 2'd2;

    reg [1:0]       st      = BOS;
    reg [8*16-1:0]  kalan   = 0;
    reg [7:0]       b       = 0;
    reg [3:0]       bit_no  = 0;     // 0 start, 1..8 veri (LSB önce), 9 stop
    reg [15:0]      say     = 0;
    reg [4:0]       bozuk   = 0;
    reg [4:0]       bayt_no = 0;     // gönderilen baytın sırası (1'den)

    assign mesgul = (st != BOS);

    always @(posedge clk) begin
        case (st)
            BOS: begin
                tx <= 1'b1;
                if (basla) begin
                    kalan   <= satir;
                    bozuk   <= bozuk_no;
                    bayt_no <= 5'd0;
                    st      <= ATLA;
                end
            end
            ATLA: begin                               // sıradaki 0 olmayan bayt
                if (kalan == 0)
                    st <= BOS;
                else if (kalan[8*16-1 -: 8] == 8'h00)
                    kalan <= kalan << 8;
                else begin
                    b       <= kalan[8*16-1 -: 8];
                    kalan   <= kalan << 8;
                    bit_no  <= 4'd0;
                    say     <= 16'd0;
                    bayt_no <= bayt_no + 5'd1;
                    st      <= GONDER;
                end
            end
            default: begin                            // GONDER
                if (bit_no == 4'd0)      tx <= 1'b0;
                else if (bit_no == 4'd9) tx <= (bozuk != 0 && bayt_no == bozuk) ? 1'b0 : 1'b1;
                else                     tx <= b[bit_no - 4'd1];
                if (say == BIT - 1) begin
                    say <= 16'd0;
                    if (bit_no == 4'd9) st <= ATLA;
                    else                bit_no <= bit_no + 4'd1;
                end else
                    say <= say + 16'd1;
            end
        endcase
    end
endmodule
