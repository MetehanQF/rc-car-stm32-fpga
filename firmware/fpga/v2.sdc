# 50 MHz sistem saati (PLL_BR0 cikisi)
create_clock -name clk_50 -period 20.0 [get_ports {clk_50}]
# Butonlar ve ESP32 UART asenkron girisler (iceride 2 FF ile senkronlaniyor)
set_false_path -from [get_ports {btn_ileri_n btn_geri_n btn_sol_n btn_sag_n btn_ek1_n btn_ek2_n uart_rx}]
