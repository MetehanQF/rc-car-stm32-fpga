// =============================================================================
// tb_uart_verici.v — testbench yardımcısı (sentezlenmez): ESP32 gibi bir metin
// satırını 115200 8N1 olarak gönderir. BIT = bir bitin saat sayısı.
//
//   basla      : 1 saatlik darbe; o andaki 'satir' gönderilir
//   satir      : sağa yaslı Verilog metni ("2048,4095\n"); baştaki 0 baytlar atlanır
//   bozuk_stop : 1 ise satırın son baytının stop biti 0 gönderilir (çerçeve hatası)
// =============================================================================
module tb_uart_verici #(
    parameter BIT = 10
)(
    input  wire             clk,
    input  wire             basla,
    input  wire [8*16-1:0]  satir,
    input  wire             bozuk_stop,
    output reg              tx = 1'b1,
    output wire             mesgul
);
    localparam BOS = 2'd0, ATLA = 2'd1, GONDER = 2'd2;

    reg [1:0]       st      = BOS;
    reg [8*16-1:0]  kalan   = 0;
    reg [7:0]       b       = 0;
    reg [3:0]       bit_no  = 0;     // 0 start, 1..8 veri (LSB önce), 9 stop
    reg [15:0]      say     = 0;
    reg             bozuk   = 0;

    assign mesgul = (st != BOS);

    always @(posedge clk) begin
        case (st)
            BOS: begin
                tx <= 1'b1;
                if (basla) begin
                    kalan <= satir;
                    bozuk <= bozuk_stop;
                    st    <= ATLA;
                end
            end
            ATLA: begin                               // sıradaki 0 olmayan bayt
                if (kalan == 0)
                    st <= BOS;
                else if (kalan[8*16-1 -: 8] == 8'h00)
                    kalan <= kalan << 8;
                else begin
                    b      <= kalan[8*16-1 -: 8];
                    kalan  <= kalan << 8;
                    bit_no <= 4'd0;
                    say    <= 16'd0;
                    st     <= GONDER;
                end
            end
            default: begin                            // GONDER
                if (bit_no == 4'd0)      tx <= 1'b0;
                else if (bit_no == 4'd9) tx <= (bozuk && kalan == 0) ? 1'b0 : 1'b1;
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
