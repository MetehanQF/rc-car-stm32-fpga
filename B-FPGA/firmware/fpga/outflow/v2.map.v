
//
// Verific Verilog Description of module top
//

module top (clk_50, btn_ileri_n, btn_geri_n, btn_sol_n, btn_sag_n, 
            btn_ek1_n, btn_ek2_n, uart_rx, sol_rpwm, sol_lpwm, sag_rpwm, 
            sag_lpwm, lamba_sol_sinyal, lamba_sag_sinyal, lamba_fren, 
            lamba_geri, lamba_far, led, buzzer);
    input clk_50 /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_INPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(35)
    input btn_ileri_n /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_INPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(37)
    input btn_geri_n /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_INPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(38)
    input btn_sol_n /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_INPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(39)
    input btn_sag_n /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_INPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(40)
    input btn_ek1_n /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_INPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(41)
    input btn_ek2_n /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_INPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(42)
    input uart_rx /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_INPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(44)
    output sol_rpwm /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_OUTPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(46)
    output sol_lpwm /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_OUTPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(47)
    output sag_rpwm /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_OUTPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(48)
    output sag_lpwm /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_OUTPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(49)
    output lamba_sol_sinyal /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_OUTPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(51)
    output lamba_sag_sinyal /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_OUTPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(52)
    output lamba_fren /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_OUTPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(53)
    output lamba_geri /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_OUTPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(54)
    output lamba_far /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_OUTPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(55)
    output [3:0]led /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_OUTPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(56)
    output buzzer /* verific EFX_ATTRIBUTE_PORT__IS_PRIMARY_OUTPUT=TRUE */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(57)
    
    wire n81;
    wire n82;
    wire n83;
    wire n84;
    wire n85;
    wire n86;
    wire n87;
    wire n88;
    wire n89;
    wire n9_2;
    wire n10_2;
    wire n12;
    wire n14;
    wire n16;
    wire n19;
    wire n21;
    wire n22;
    wire n23;
    wire n24;
    wire n25;
    wire n26;
    wire n27;
    wire n79;
    wire n80;
    wire n76;
    
    wire \u_buton/d5/n38 , \u_buton/d5/add_30/n16 , \u_buton/d5/n39 , 
        \u_buton/d5/add_30/n14 , \u_lamba/n417 , \u_lamba/sub_62/add_2/n28 , 
        \pwm_sayac[0] , n28, \add_28/n2 , \sol_motor[0] , \u_kumanda/u_cmd_parser/n43 , 
        \u_kumanda/u_cmd_parser/add_10/n12 , \u_kumanda/u_cmd_parser/n44 , 
        \u_kumanda/u_cmd_parser/add_10/n10 , \u_kumanda/u_cmd_parser/n45 , 
        \u_kumanda/u_cmd_parser/add_10/n8 , \u_kumanda/u_cmd_parser/n46 , 
        \u_kumanda/u_cmd_parser/add_10/n6 , \sag_motor[0] , \por_say[0] , 
        \u_buton/d5/n40 , \u_buton/d5/add_30/n12 , \u_buton/d5/n41 , \u_buton/d5/add_30/n10 , 
        \pwm_sayac[1] , \pwm_sayac[2] , \pwm_sayac[3] , \pwm_sayac[4] , 
        \pwm_sayac[5] , \pwm_sayac[6] , \pwm_sayac[7] , \pwm_sayac[8] , 
        \pwm_sayac[9] , \pwm_sayac[10] , \pwm_sayac[11] , \u_buton/d5/n42 , 
        \u_buton/d5/add_30/n8 , \u_lamba/n418 , \u_lamba/sub_62/add_2/n26 , 
        \sol_motor[1] , \sol_motor[2] , \sol_motor[3] , \sol_motor[4] , 
        \sol_motor[5] , \sol_motor[6] , \sol_motor[7] , \sol_motor[8] , 
        \sol_motor[9] , \sol_motor[10] , \sol_motor[11] , \sol_motor[12] , 
        \sol_motor[13] , \sol_motor[14] , \sol_motor[15] , \u_buton/d1/counter[2] , 
        \u_buton/d1/counter[3] , \u_kumanda/u_cmd_parser/n19 , \u_kumanda/u_cmd_parser/n20 , 
        \u_kumanda/u_cmd_parser/add_144/n26 , \u_kumanda/u_cmd_parser/n21 , 
        \u_kumanda/u_cmd_parser/add_144/n24 , \u_kumanda/u_cmd_parser/n22 , 
        \u_kumanda/u_cmd_parser/add_144/n22 , \u_kumanda/u_cmd_parser/n23 , 
        \u_kumanda/u_cmd_parser/add_144/n20 , \u_lamba/n419 , \u_lamba/sub_62/add_2/n24 , 
        \hiz_kademe[0] , \u_kumanda/u_cmd_parser/n24 , \u_kumanda/u_cmd_parser/add_144/n18 , 
        \u_buton/d1/n45 , \u_buton/d1/add_30/n2 , \u_lamba/n420 , \u_lamba/sub_62/add_2/n22 , 
        \u_buton/d5/n43 , \u_buton/d5/add_30/n6 , \u_buton/hiz_onceki , 
        \u_buton/d1/s2 , \u_buton/d1/counter[0] , \u_buton/d2/n45 , \u_buton/d2/add_30/n2 , 
        \u_buton/d1/counter[1] , \u_buton/d1/kararli , \u_buton/d1/counter[4] , 
        \u_buton/d6/n35 , \u_buton/d6/add_30/n22 , \u_buton/d1/s1 , \u_buton/d1/counter[5] , 
        \u_buton/d1/counter[6] , \u_buton/d1/counter[7] , \u_buton/d1/counter[8] , 
        \u_buton/d1/counter[9] , \u_buton/d1/counter[10] , \u_buton/d1/counter[11] , 
        \u_buton/d1/counter[12] , \u_buton/d1/counter[13] , \u_buton/d1/counter[14] , 
        \u_buton/d1/counter[15] , \u_buton/d1/counter[16] , \u_buton/d1/counter[17] , 
        \u_buton/d1/counter[18] , \u_buton/d1/counter[19] , \u_buton/d1/counter[20] , 
        \u_buton/d1/counter[21] , \u_buton/d1/counter[22] , \u_buton/d1/counter[23] , 
        \u_buton/d1/counter[24] , \u_buton/d1/counter[25] , \u_buton/d1/counter[26] , 
        \u_buton/d1/counter[27] , \u_buton/d1/counter[28] , \u_buton/d1/counter[29] , 
        \u_buton/d1/counter[30] , \u_buton/d1/counter[31] , \u_lamba/n421 , 
        \u_lamba/sub_62/add_2/n20 , \u_lamba/n422 , \u_lamba/sub_62/add_2/n18 , 
        \u_buton/d2/counter[3] , \u_buton/d2/counter[2] , \u_buton/d2/s2 , 
        \u_buton/d2/counter[0] , \u_buton/d3/n45 , \u_buton/d3/add_30/n2 , 
        \u_buton/d2/counter[1] , \u_buton/d2/kararli , \u_buton/d2/counter[4] , 
        \u_buton/d6/n36 , \u_buton/d6/add_30/n20 , \u_buton/d2/s1 , \u_buton/d2/counter[5] , 
        \u_buton/d2/counter[6] , \u_buton/d2/counter[7] , \u_buton/d2/counter[8] , 
        \u_buton/d2/counter[9] , \u_buton/d2/counter[10] , \u_buton/d2/counter[11] , 
        \u_buton/d2/counter[12] , \u_buton/d2/counter[13] , \u_buton/d2/counter[14] , 
        \u_buton/d2/counter[15] , \u_buton/d2/counter[16] , \u_buton/d2/counter[17] , 
        \u_buton/d2/counter[18] , \u_buton/d2/counter[19] , \u_buton/d2/counter[20] , 
        \u_buton/d2/counter[21] , \u_buton/d2/counter[22] , \u_buton/d2/counter[23] , 
        \u_buton/d2/counter[24] , \u_buton/d2/counter[25] , \u_buton/d2/counter[26] , 
        \u_buton/d2/counter[27] , \u_buton/d2/counter[28] , \u_buton/d2/counter[29] , 
        \u_buton/d2/counter[30] , \u_buton/d2/counter[31] , \u_lamba/n423 , 
        \u_lamba/sub_62/add_2/n16 , \u_lamba/n424 , \u_lamba/sub_62/add_2/n14 , 
        \u_buton/d3/counter[3] , \u_buton/d3/counter[2] , \u_buton/d3/s2 , 
        \u_buton/d3/counter[0] , \u_buton/d4/n45 , \u_buton/d4/add_30/n2 , 
        \u_buton/d3/counter[1] , \u_buton/d3/kararli , \u_buton/d3/counter[4] , 
        \u_buton/d6/n37 , \u_buton/d6/add_30/n18 , \u_buton/d3/s1 , \u_buton/d3/counter[5] , 
        \u_buton/d3/counter[6] , \u_buton/d3/counter[7] , \u_buton/d3/counter[8] , 
        \u_buton/d3/counter[9] , \u_buton/d3/counter[10] , \u_buton/d3/counter[11] , 
        \u_buton/d3/counter[12] , \u_buton/d3/counter[13] , \u_buton/d3/counter[14] , 
        \u_buton/d3/counter[15] , \u_buton/d3/counter[16] , \u_buton/d3/counter[17] , 
        \u_buton/d3/counter[18] , \u_buton/d3/counter[19] , \u_buton/d3/counter[20] , 
        \u_buton/d3/counter[21] , \u_buton/d3/counter[22] , \u_buton/d3/counter[23] , 
        \u_buton/d3/counter[24] , \u_buton/d3/counter[25] , \u_buton/d3/counter[26] , 
        \u_buton/d3/counter[27] , \u_buton/d3/counter[28] , \u_buton/d3/counter[29] , 
        \u_buton/d3/counter[30] , \u_buton/d3/counter[31] , \u_lamba/n425 , 
        \u_lamba/sub_62/add_2/n12 , \u_lamba/n426 , \u_lamba/sub_62/add_2/n10 , 
        \u_buton/d4/counter[3] , \u_buton/d4/counter[2] , \u_buton/d4/s2 , 
        \u_buton/d4/counter[0] , \u_buton/d5/n45 , \u_buton/d5/add_30/n2 , 
        \u_buton/d4/counter[1] , \u_buton/d4/kararli , \u_buton/d4/counter[4] , 
        \u_buton/d6/n38 , \u_buton/d6/add_30/n16 , \u_buton/d4/s1 , \u_buton/d4/counter[5] , 
        \u_buton/d4/counter[6] , \u_buton/d4/counter[7] , \u_buton/d4/counter[8] , 
        \u_buton/d4/counter[9] , \u_buton/d4/counter[10] , \u_buton/d4/counter[11] , 
        \u_buton/d4/counter[12] , \u_buton/d4/counter[13] , \u_buton/d4/counter[14] , 
        \u_buton/d4/counter[15] , \u_buton/d4/counter[16] , \u_buton/d4/counter[17] , 
        \u_buton/d4/counter[18] , \u_buton/d4/counter[19] , \u_buton/d4/counter[20] , 
        \u_buton/d4/counter[21] , \u_buton/d4/counter[22] , \u_buton/d4/counter[23] , 
        \u_buton/d4/counter[24] , \u_buton/d4/counter[25] , \u_buton/d4/counter[26] , 
        \u_buton/d4/counter[27] , \u_buton/d4/counter[28] , \u_buton/d4/counter[29] , 
        \u_buton/d4/counter[30] , \u_buton/d4/counter[31] , \u_lamba/n427 , 
        \u_lamba/sub_62/add_2/n8 , \u_lamba/n428 , \u_lamba/sub_62/add_2/n6 , 
        \u_buton/d5/counter[3] , \u_buton/d5/counter[2] , \u_buton/d5/s2 , 
        \u_buton/d5/counter[0] , \u_buton/d6/n45 , \u_buton/d6/add_30/n2 , 
        \u_buton/d5/counter[1] , \u_buton/d5/counter[4] , \u_buton/d6/n39 , 
        \u_buton/d6/add_30/n14 , \u_buton/d5/s1 , \u_buton/d5/counter[5] , 
        \u_buton/d5/counter[6] , \u_buton/d5/counter[7] , \u_buton/d5/counter[8] , 
        \u_buton/d5/counter[9] , \u_buton/d5/counter[10] , \u_buton/d5/counter[11] , 
        \u_buton/d5/counter[12] , \u_buton/d5/counter[13] , \u_buton/d5/counter[14] , 
        \u_buton/d5/counter[15] , \u_buton/d5/counter[16] , \u_buton/d5/counter[17] , 
        \u_buton/d5/counter[18] , \u_buton/d5/counter[19] , \u_buton/d5/counter[20] , 
        \u_buton/d5/counter[21] , \u_buton/d5/counter[22] , \u_buton/d5/counter[23] , 
        \u_buton/d5/counter[24] , \u_buton/d5/counter[25] , \u_buton/d5/counter[26] , 
        \u_buton/d5/counter[27] , \u_buton/d5/counter[28] , \u_buton/d5/counter[29] , 
        \u_buton/d5/counter[30] , \u_buton/d5/counter[31] , \u_lamba/n429 , 
        \u_lamba/sub_62/add_2/n4 , \u_buton/d6/counter[3] , \u_buton/d6/counter[2] , 
        \u_buton/d6/s2 , \u_buton/d6/counter[0] , \u_kumanda/n211 , \u_kumanda/add_38/n2 , 
        \u_buton/d6/counter[1] , \u_buton/d6/kararli , \u_buton/d6/counter[4] , 
        \u_buton/d6/n40 , \u_buton/d6/add_30/n12 , \u_buton/d6/s1 , \u_buton/d6/counter[5] , 
        \u_buton/d6/counter[6] , \u_buton/d6/counter[7] , \u_buton/d6/counter[8] , 
        \u_buton/d6/counter[9] , \u_buton/d6/counter[10] , \u_buton/d6/counter[11] , 
        \u_buton/d6/counter[12] , \u_buton/d6/counter[13] , \u_buton/d6/counter[14] , 
        \u_buton/d6/counter[15] , \u_buton/d6/counter[16] , \u_buton/d6/counter[17] , 
        \u_buton/d6/counter[18] , \u_buton/d6/counter[19] , \u_buton/d6/counter[20] , 
        \u_buton/d6/counter[21] , \u_buton/d6/counter[22] , \u_buton/d6/counter[23] , 
        \u_buton/d6/counter[24] , \u_buton/d6/counter[25] , \u_buton/d6/counter[26] , 
        \u_buton/d6/counter[27] , \u_buton/d6/counter[28] , \u_buton/d6/counter[29] , 
        \u_buton/d6/counter[30] , \u_buton/d6/counter[31] , \u_lamba/toplam[16] , 
        \hiz_kademe[1] , \u_lamba/toplam[15] , \u_lamba/add_55/n32 , \u_lamba/toplam[14] , 
        \u_lamba/add_55/n30 , \u_lamba/toplam[13] , \u_lamba/add_55/n28 , 
        \u_lamba/toplam[12] , \u_lamba/add_55/n26 , \u_kumanda/u_cmd_parser/n25 , 
        \u_kumanda/u_cmd_parser/add_144/n16 , \u_lamba/toplam[11] , \u_lamba/add_55/n24 , 
        \u_lamba/toplam[10] , \u_lamba/add_55/n22 , \u_kumanda/y_reg[0] , 
        \u_kumanda/bekci_sayac[0] , \u_kumanda/u_cmd_parser/n26 , \u_kumanda/u_cmd_parser/add_144/n14 , 
        \u_kumanda/u_cmd_parser/n27 , \u_kumanda/u_cmd_parser/add_144/n12 , 
        \u_kumanda/u_cmd_parser/n29 , \u_kumanda/u_cmd_parser/add_144/n8 , 
        \u_lamba/toplam[9] , \u_lamba/add_55/n20 , \bt_gaz[0] , \u_buton/d5/n44 , 
        \u_buton/d5/add_30/n4 , baglanti_var, n2500, n2501, n2502, 
        n2503, \clk_50~O , \u_kumanda/u_cmd_parser/n28 , \u_kumanda/u_cmd_parser/add_144/n10 , 
        \bt_direksiyon[0] , \u_kumanda/x_reg[0] , \u_kumanda/rx_valid , 
        \u_lamba/toplam[8] , \u_lamba/add_55/n18 , \u_buton/d6/n41 , \u_buton/d6/add_30/n10 , 
        \u_lamba/toplam[7] , \u_lamba/add_55/n16 , \u_lamba/toplam[6] , 
        \u_lamba/add_55/n14 , \u_lamba/toplam[5] , \u_lamba/add_55/n12 , 
        \u_lamba/toplam[4] , \u_lamba/add_55/n10 , \u_buton/d4/n15 , \add_30/n18 , 
        \u_lamba/toplam[3] , \u_lamba/add_55/n8 , \u_lamba/toplam[2] , 
        \u_lamba/add_55/n6 , \u_buton/d4/n16 , \u_buton/d4/add_30/n60 , 
        \u_lamba/toplam[1] , \u_lamba/add_55/n4 , \u_lamba/n160 , \u_lamba/n161 , 
        \u_lamba/add_119/n14 , \u_lamba/n162 , \u_lamba/add_119/n12 , 
        \u_lamba/n163 , \u_lamba/add_119/n10 , \u_buton/d4/n17 , \u_buton/d4/add_30/n58 , 
        \u_buton/d4/n18 , \u_buton/d4/add_30/n56 , \u_buton/d4/n19 , \u_buton/d4/add_30/n54 , 
        \u_buton/d4/n20 , \u_buton/d4/add_30/n52 , \u_buton/d4/n21 , \u_buton/d4/add_30/n50 , 
        \u_kumanda/u_uart_rx/state[0] , \u_kumanda/rx_err , \u_kumanda/u_uart_rx/cnt[0] , 
        \u_kumanda/rx_data[0] , \u_kumanda/u_uart_rx/shift[0] , \u_kumanda/u_uart_rx/bitn[0] , 
        \u_kumanda/u_uart_rx/sync[0] , \u_buton/d4/n22 , \u_buton/d4/add_30/n48 , 
        \u_lamba/n164 , \u_lamba/add_119/n8 , \u_lamba/n165 , \u_lamba/add_119/n6 , 
        \u_buton/d4/n23 , \u_buton/d4/add_30/n46 , \u_buton/d4/n24 , \u_buton/d4/add_30/n44 , 
        \u_buton/d4/n25 , \u_buton/d4/add_30/n42 , \u_buton/d4/n26 , \u_buton/d4/add_30/n40 , 
        \u_buton/d4/n27 , \u_buton/d4/add_30/n38 , \u_buton/d4/n28 , \u_buton/d4/add_30/n36 , 
        \u_buton/d4/n29 , \u_buton/d4/add_30/n34 , \u_buton/d4/n30 , \u_buton/d4/add_30/n32 , 
        \u_buton/d4/n31 , \u_buton/d4/add_30/n30 , \u_buton/d4/n32 , \u_buton/d4/add_30/n28 , 
        \u_buton/d4/n33 , \u_buton/d4/add_30/n26 , \u_buton/d4/n34 , \u_buton/d4/add_30/n24 , 
        \u_buton/d4/n35 , \u_buton/d4/add_30/n22 , \u_buton/d4/n36 , \u_buton/d4/add_30/n20 , 
        \u_buton/d4/n37 , \u_buton/d4/add_30/n18 , \u_buton/d4/n38 , \u_buton/d4/add_30/n16 , 
        \u_buton/d4/n39 , \u_buton/d4/add_30/n14 , \u_buton/d4/n40 , \u_buton/d4/add_30/n12 , 
        \u_buton/d4/n41 , \u_buton/d4/add_30/n10 , \u_buton/d4/n42 , \u_buton/d4/add_30/n8 , 
        \u_buton/d4/n43 , \u_buton/d4/add_30/n6 , \u_lamba/n166 , \u_lamba/add_119/n4 , 
        \u_buton/d4/n44 , \u_buton/d4/add_30/n4 , \u_buton/d3/n15 , \u_buton/d3/n16 , 
        \u_buton/d3/add_30/n60 , \u_buton/d3/n17 , \u_buton/d3/add_30/n58 , 
        \u_buton/d3/n18 , \u_buton/d3/add_30/n56 , \u_buton/d3/n19 , \u_buton/d3/add_30/n54 , 
        \u_buton/d3/n20 , \u_buton/d3/add_30/n52 , \u_buton/d3/n21 , \u_buton/d3/add_30/n50 , 
        \u_lamba/n136 , \u_lamba/n137 , \u_lamba/add_117/n14 , \u_lamba/n138 , 
        \u_lamba/add_117/n12 , \u_lamba/n139 , \u_lamba/add_117/n10 , 
        \u_buton/d3/n22 , \u_buton/d3/add_30/n48 , \u_buton/d3/n23 , \u_buton/d3/add_30/n46 , 
        \u_buton/d3/n24 , \u_buton/d3/add_30/n44 , \u_buton/d3/n25 , \u_buton/d3/add_30/n42 , 
        \u_buton/d3/n26 , \u_buton/d3/add_30/n40 , \u_buton/d3/n27 , \u_buton/d3/add_30/n38 , 
        \u_buton/d3/n28 , \u_buton/d3/add_30/n36 , \u_buton/d3/n29 , \u_buton/d3/add_30/n34 , 
        \u_buton/d3/n30 , \u_buton/d3/add_30/n32 , \u_buton/d3/n31 , \u_buton/d3/add_30/n30 , 
        \u_buton/d3/n32 , \u_buton/d3/add_30/n28 , \u_buton/d3/n33 , \u_buton/d3/add_30/n26 , 
        \u_buton/d3/n34 , \u_buton/d3/add_30/n24 , \u_buton/d3/n35 , \u_buton/d3/add_30/n22 , 
        \u_buton/d3/n36 , \u_buton/d3/add_30/n20 , \u_buton/d3/n37 , \u_buton/d3/add_30/n18 , 
        \u_buton/d3/n38 , \u_buton/d3/add_30/n16 , \u_buton/d3/n39 , \u_buton/d3/add_30/n14 , 
        \u_kumanda/u_map_x/scaled[12] , \u_kumanda/u_map_x/scaled[11] , 
        \u_kumanda/u_map_x/scaled[10] , \u_kumanda/u_map_x/scaled[9] , \u_kumanda/u_map_x/scaled[8] , 
        \u_kumanda/u_map_x/scaled[7] , \u_kumanda/u_map_x/scaled[6] , \u_kumanda/u_map_x/scaled[5] , 
        \u_kumanda/u_map_x/scaled[4] , \u_kumanda/u_map_x/scaled[3] , \u_kumanda/u_map_x/scaled[2] , 
        \u_kumanda/u_map_x/scaled[1] , \u_kumanda/u_map_x/scaled[0] , \u_kumanda/n189 , 
        \u_kumanda/n190 , \u_kumanda/add_38/n44 , \u_kumanda/n191 , \u_kumanda/add_38/n42 , 
        \u_kumanda/n192 , \u_kumanda/add_38/n40 , \u_kumanda/n193 , \u_kumanda/add_38/n38 , 
        \u_kumanda/n194 , \u_kumanda/add_38/n36 , \u_kumanda/u_uart_rx/state[1] , 
        \u_kumanda/u_uart_rx/cnt[1] , \u_kumanda/u_uart_rx/cnt[2] , \u_kumanda/u_uart_rx/cnt[3] , 
        \u_kumanda/u_uart_rx/cnt[4] , \u_kumanda/u_uart_rx/cnt[5] , \u_kumanda/u_uart_rx/cnt[6] , 
        \u_kumanda/u_uart_rx/cnt[7] , \u_kumanda/u_uart_rx/cnt[8] , \u_kumanda/rx_data[1] , 
        \u_kumanda/rx_data[2] , \u_kumanda/rx_data[3] , \u_kumanda/rx_data[4] , 
        \u_kumanda/rx_data[5] , \u_kumanda/rx_data[6] , \u_kumanda/rx_data[7] , 
        \u_kumanda/u_uart_rx/shift[1] , \u_kumanda/u_uart_rx/shift[2] , 
        \u_kumanda/u_uart_rx/shift[3] , \u_kumanda/u_uart_rx/shift[4] , 
        \u_kumanda/u_uart_rx/shift[5] , \u_kumanda/u_uart_rx/shift[6] , 
        \u_kumanda/u_uart_rx/shift[7] , \u_kumanda/u_uart_rx/bitn[1] , \u_kumanda/u_uart_rx/bitn[2] , 
        \u_kumanda/u_uart_rx/sync[1] , \u_kumanda/u_map_y/n178 , \u_kumanda/u_map_y/unary_minus_34/add_3/n16 , 
        \u_kumanda/u_cmd_parser/n47 , \u_kumanda/u_cmd_parser/add_10/n4 , 
        \u_kumanda/u_map_x/n185 , \u_kumanda/u_map_x/unary_minus_34/add_3/n2 , 
        \u_lamba/n140 , \u_lamba/add_117/n8 , \u_lamba/n141 , \u_lamba/add_117/n6 , 
        \u_lamba/n142 , \u_lamba/add_117/n4 , \u_buton/d6/n42 , \u_buton/d6/add_30/n8 , 
        \u_lamba/n112 , \u_lamba/n113 , \u_lamba/add_115/n14 , \u_lamba/n114 , 
        \u_lamba/add_115/n12 , \u_lamba/n115 , \u_lamba/add_115/n10 , 
        \u_kumanda/n195 , \u_kumanda/add_38/n34 , \u_kumanda/n196 , \u_kumanda/add_38/n32 , 
        \u_buton/d3/n40 , \u_buton/d3/add_30/n12 , \u_kumanda/n197 , \u_kumanda/add_38/n30 , 
        \u_kumanda/u_cmd_parser/acc[0] , \u_kumanda/u_cmd_parser/ndig[0] , 
        \u_kumanda/u_cmd_parser/x_tmp[0] , \u_kumanda/u_cmd_parser/in_y , 
        \u_kumanda/u_cmd_parser/bad , \u_kumanda/cmd_x[0] , \u_kumanda/cmd_y[0] , 
        \u_kumanda/cmd_valid , \u_buton/d3/n41 , \u_buton/d3/add_30/n10 , 
        \u_lamba/n116 , \u_lamba/add_115/n8 , \u_lamba/n117 , \u_lamba/add_115/n6 , 
        \u_lamba/n118 , \u_lamba/add_115/n4 , \u_lamba/n9 , \u_lamba/n10 , 
        \u_lamba/add_112/n60 , \u_lamba/n11 , \u_lamba/add_112/n58 , \u_lamba/n12 , 
        \u_lamba/add_112/n56 , \u_lamba/n13 , \u_lamba/add_112/n54 , \u_lamba/n14 , 
        \u_lamba/add_112/n52 , \u_lamba/n15 , \u_lamba/add_112/n50 , \u_lamba/n16 , 
        \u_lamba/add_112/n48 , \u_lamba/n17 , \u_lamba/add_112/n46 , \u_lamba/n18 , 
        \u_lamba/add_112/n44 , \u_lamba/n19 , \u_lamba/add_112/n42 , \u_lamba/n20 , 
        \u_lamba/add_112/n40 , \u_buton/d3/n42 , \u_buton/d3/add_30/n8 , 
        \u_buton/d3/n43 , \u_buton/d3/add_30/n6 , \u_buton/d3/n44 , \u_buton/d3/add_30/n4 , 
        \u_lamba/n21 , \u_lamba/add_112/n38 , \u_lamba/n22 , \u_lamba/add_112/n36 , 
        \u_lamba/n23 , \u_lamba/add_112/n34 , \u_lamba/n24 , \u_lamba/add_112/n32 , 
        \u_lamba/n25 , \u_lamba/add_112/n30 , \u_lamba/n26 , \u_lamba/add_112/n28 , 
        \u_lamba/n27 , \u_lamba/add_112/n26 , \u_lamba/n28 , \u_lamba/add_112/n24 , 
        \u_lamba/n29 , \u_lamba/add_112/n22 , \u_lamba/n30 , \u_lamba/add_112/n20 , 
        \u_lamba/n31 , \u_lamba/add_112/n18 , \u_lamba/n32 , \u_lamba/add_112/n16 , 
        \u_lamba/n33 , \u_lamba/add_112/n14 , \u_lamba/n34 , \u_lamba/add_112/n12 , 
        \u_lamba/n35 , \u_lamba/add_112/n10 , \u_kumanda/u_cmd_parser/acc[1] , 
        \u_kumanda/u_cmd_parser/acc[2] , \u_kumanda/u_cmd_parser/acc[3] , 
        \u_kumanda/u_cmd_parser/acc[4] , \u_kumanda/u_cmd_parser/acc[5] , 
        \u_kumanda/u_cmd_parser/acc[6] , \u_kumanda/u_cmd_parser/acc[7] , 
        \u_kumanda/u_cmd_parser/acc[8] , \u_kumanda/u_cmd_parser/acc[9] , 
        \u_kumanda/u_cmd_parser/acc[10] , \u_kumanda/u_cmd_parser/acc[11] , 
        \u_kumanda/u_cmd_parser/acc[12] , \u_kumanda/u_cmd_parser/acc[13] , 
        \u_kumanda/u_cmd_parser/ndig[1] , \u_kumanda/u_cmd_parser/ndig[2] , 
        \u_kumanda/u_cmd_parser/x_tmp[1] , \u_kumanda/u_cmd_parser/x_tmp[2] , 
        \u_kumanda/u_cmd_parser/x_tmp[3] , \u_kumanda/u_cmd_parser/x_tmp[4] , 
        \u_kumanda/u_cmd_parser/x_tmp[5] , \u_kumanda/u_cmd_parser/x_tmp[6] , 
        \u_kumanda/u_cmd_parser/x_tmp[7] , \u_kumanda/u_cmd_parser/x_tmp[8] , 
        \u_kumanda/u_cmd_parser/x_tmp[9] , \u_kumanda/u_cmd_parser/x_tmp[10] , 
        \u_kumanda/u_cmd_parser/x_tmp[11] , \u_kumanda/cmd_x[1] , \u_kumanda/cmd_x[2] , 
        \u_kumanda/cmd_x[3] , \u_kumanda/cmd_x[4] , \u_kumanda/cmd_x[5] , 
        \u_kumanda/cmd_x[6] , \u_kumanda/cmd_x[7] , \u_kumanda/cmd_x[8] , 
        \u_kumanda/cmd_x[9] , \u_kumanda/cmd_x[10] , \u_kumanda/cmd_x[11] , 
        \u_kumanda/cmd_y[1] , \u_kumanda/cmd_y[2] , \u_kumanda/cmd_y[3] , 
        \u_kumanda/cmd_y[4] , \u_kumanda/cmd_y[5] , \u_kumanda/cmd_y[6] , 
        \u_kumanda/cmd_y[7] , \u_kumanda/cmd_y[8] , \u_kumanda/cmd_y[9] , 
        \u_kumanda/cmd_y[10] , \u_kumanda/cmd_y[11] , \u_lamba/n36 , \u_lamba/add_112/n8 , 
        \u_lamba/n37 , \u_lamba/add_112/n6 , \u_lamba/n38 , \u_lamba/add_112/n4 , 
        \u_sag_motor/n141 , \u_sag_motor/n142 , \u_sag_motor/add_132/n30 , 
        \u_sag_motor/n143 , \u_sag_motor/add_132/n28 , \u_sag_motor/n144 , 
        \u_sag_motor/add_132/n26 , \u_sag_motor/n145 , \u_sag_motor/add_132/n24 , 
        \u_sag_motor/n146 , \u_sag_motor/add_132/n22 , \u_sag_motor/n147 , 
        \u_sag_motor/add_132/n20 , \u_sag_motor/n148 , \u_sag_motor/add_132/n18 , 
        \u_sag_motor/n149 , \u_sag_motor/add_132/n16 , \u_sag_motor/n150 , 
        \u_sag_motor/add_132/n14 , \u_sag_motor/n151 , \u_sag_motor/add_132/n12 , 
        \u_kumanda/y_reg[1] , \u_kumanda/y_reg[2] , \u_kumanda/y_reg[3] , 
        \u_kumanda/y_reg[4] , \u_kumanda/y_reg[5] , \u_kumanda/y_reg[6] , 
        \u_kumanda/y_reg[7] , \u_kumanda/y_reg[8] , \u_kumanda/y_reg[9] , 
        \u_kumanda/y_reg[10] , \u_kumanda/y_reg[11] , \u_kumanda/bekci_sayac[1] , 
        \u_kumanda/bekci_sayac[2] , \u_kumanda/bekci_sayac[3] , \u_kumanda/bekci_sayac[4] , 
        \u_kumanda/bekci_sayac[5] , \u_kumanda/bekci_sayac[6] , \u_kumanda/bekci_sayac[7] , 
        \u_kumanda/bekci_sayac[8] , \u_kumanda/bekci_sayac[9] , \u_kumanda/bekci_sayac[10] , 
        \u_kumanda/bekci_sayac[11] , \u_kumanda/bekci_sayac[12] , \u_kumanda/bekci_sayac[13] , 
        \u_kumanda/bekci_sayac[14] , \u_kumanda/bekci_sayac[15] , \u_kumanda/bekci_sayac[16] , 
        \u_kumanda/bekci_sayac[17] , \u_kumanda/bekci_sayac[18] , \u_kumanda/bekci_sayac[19] , 
        \u_kumanda/bekci_sayac[20] , \u_kumanda/bekci_sayac[21] , \u_kumanda/bekci_sayac[22] , 
        \u_kumanda/bekci_sayac[23] , \u_kumanda/u_map_y/n179 , \u_kumanda/u_map_y/unary_minus_34/add_3/n14 , 
        \u_kumanda/n198 , \u_kumanda/add_38/n28 , \u_kumanda/n199 , \u_kumanda/add_38/n26 , 
        \u_kumanda/hiz_x[1] , \u_kumanda/hiz_x[0] , \u_kumanda/u_map_y/n180 , 
        \u_kumanda/u_map_y/unary_minus_34/add_3/n12 , \u_kumanda/u_map_y/n181 , 
        \u_kumanda/u_map_y/unary_minus_34/add_3/n10 , \u_kumanda/u_map_y/n185 , 
        \u_kumanda/u_map_y/unary_minus_34/add_3/n2 , \u_kumanda/hiz_x[2] , 
        \u_kumanda/hiz_x[3] , \u_kumanda/hiz_x[4] , \u_kumanda/hiz_x[5] , 
        \u_kumanda/hiz_x[6] , \u_kumanda/hiz_x[7] , \u_kumanda/hiz_x[8] , 
        \u_kumanda/hiz_x[9] , \u_kumanda/hiz_x[10] , \u_kumanda/hiz_x[11] , 
        \u_kumanda/hiz_x[12] , \u_kumanda/u_map_y/n182 , \u_kumanda/u_map_y/unary_minus_34/add_3/n8 , 
        \u_kumanda/u_map_y/n183 , \u_kumanda/u_map_y/unary_minus_34/add_3/n6 , 
        \u_buton/d2/n15 , \u_kumanda/u_map_y/n184 , \u_kumanda/u_map_y/unary_minus_34/add_3/n4 , 
        \u_kumanda/n200 , \u_kumanda/add_38/n24 , \u_kumanda/hiz_y[1] , 
        \u_kumanda/hiz_y[0] , \u_secici/u_mixer/sol_ham[0] , \u_secici/u_mixer/add_3/n2 , 
        \u_kumanda/hiz_y[2] , \u_kumanda/hiz_y[3] , \u_kumanda/hiz_y[4] , 
        \u_kumanda/hiz_y[5] , \u_kumanda/hiz_y[6] , \u_kumanda/hiz_y[7] , 
        \u_kumanda/hiz_y[8] , \u_kumanda/hiz_y[9] , \u_kumanda/hiz_y[10] , 
        \u_kumanda/hiz_y[11] , \u_kumanda/hiz_y[12] , \u_buton/d2/n16 , 
        \u_buton/d2/add_30/n60 , \u_sag_motor/n152 , \u_sag_motor/add_132/n10 , 
        \bt_gaz[1] , \bt_gaz[2] , \bt_gaz[3] , \bt_gaz[4] , \bt_gaz[5] , 
        \bt_gaz[6] , \bt_gaz[7] , \bt_gaz[8] , \bt_gaz[9] , \bt_gaz[10] , 
        \bt_gaz[11] , \bt_gaz[12] , \bt_direksiyon[1] , \bt_direksiyon[2] , 
        \bt_direksiyon[3] , \bt_direksiyon[4] , \bt_direksiyon[5] , \bt_direksiyon[6] , 
        \bt_direksiyon[7] , \bt_direksiyon[8] , \bt_direksiyon[9] , \bt_direksiyon[10] , 
        \bt_direksiyon[11] , \bt_direksiyon[12] , \u_kumanda/x_reg[1] , 
        \u_kumanda/x_reg[2] , \u_kumanda/x_reg[3] , \u_kumanda/x_reg[4] , 
        \u_kumanda/x_reg[5] , \u_kumanda/x_reg[6] , \u_kumanda/x_reg[7] , 
        \u_kumanda/x_reg[8] , \u_kumanda/x_reg[9] , \u_kumanda/x_reg[10] , 
        \u_kumanda/x_reg[11] , \u_buton/d2/n17 , \u_buton/d2/add_30/n58 , 
        \u_buton/d2/n18 , \u_buton/d2/add_30/n56 , \u_buton/d2/n19 , \u_buton/d2/add_30/n54 , 
        \u_buton/d2/n20 , \u_buton/d2/add_30/n52 , \u_buton/d2/n21 , \u_buton/d2/add_30/n50 , 
        \u_kumanda/n201 , \u_kumanda/add_38/n22 , \mod[0] , \u_buton/d2/n22 , 
        \u_buton/d2/add_30/n48 , \u_buton/d2/n23 , \u_buton/d2/add_30/n46 , 
        \u_buton/d2/n24 , \u_buton/d2/add_30/n44 , \u_buton/d2/n25 , \u_buton/d2/add_30/n42 , 
        \u_buton/d2/n26 , \u_buton/d2/add_30/n40 , \u_buton/d2/n27 , \u_buton/d2/add_30/n38 , 
        \u_buton/d2/n28 , \u_buton/d2/add_30/n36 , \u_buton/d2/n29 , \u_buton/d2/add_30/n34 , 
        \u_buton/d2/n30 , \u_buton/d2/add_30/n32 , \u_buton/d2/n31 , \u_buton/d2/add_30/n30 , 
        \u_buton/d2/n32 , \u_buton/d2/add_30/n28 , \u_buton/d2/n33 , \u_buton/d2/add_30/n26 , 
        \u_buton/d2/n34 , \u_buton/d2/add_30/n24 , \u_buton/d2/n35 , \u_buton/d2/add_30/n22 , 
        \u_buton/d2/n36 , \u_buton/d2/add_30/n20 , \u_buton/d2/n37 , \u_buton/d2/add_30/n18 , 
        \u_kumanda/u_map_x/n173 , \u_kumanda/u_map_x/n174 , \u_kumanda/u_map_x/unary_minus_34/add_3/n24 , 
        \u_secici/u_mixer/sag_ham[0] , \u_secici/u_mixer/sub_4/add_2/n2 , 
        \u_sol_motor/n156 , \u_sol_motor/add_132/n2 , \u_buton/d2/n38 , 
        \u_buton/d2/add_30/n16 , \u_buton/d2/n39 , \u_buton/d2/add_30/n14 , 
        \sag_hiz[3] , \sag_hiz[4] , \sag_hiz[5] , \sag_hiz[6] , \sag_hiz[7] , 
        \sag_hiz[8] , \sag_hiz[9] , \sag_hiz[10] , \sag_hiz[11] , \sag_hiz[12] , 
        \mod[1] , \sol_hiz[3] , \sol_hiz[4] , \sol_hiz[5] , \sol_hiz[6] , 
        \sol_hiz[7] , \sol_hiz[8] , \sol_hiz[9] , \sol_hiz[10] , \sol_hiz[11] , 
        \sol_hiz[12] , \u_buton/d2/n40 , \u_buton/d2/add_30/n12 , \u_kumanda/n202 , 
        \u_kumanda/add_38/n20 , \u_kumanda/n203 , \u_kumanda/add_38/n18 , 
        \sag_motor[1] , \sag_motor[2] , \sag_motor[3] , \sag_motor[4] , 
        \sag_motor[5] , \sag_motor[6] , \sag_motor[7] , \sag_motor[8] , 
        \sag_motor[9] , \sag_motor[10] , \sag_motor[11] , \sag_motor[12] , 
        \sag_motor[13] , \sag_motor[14] , \sag_motor[15] , \u_kumanda/u_map_x/n175 , 
        \u_kumanda/u_map_x/unary_minus_34/add_3/n22 , \u_sag_motor/n153 , 
        \u_sag_motor/add_132/n8 , \u_sag_motor/n154 , \u_sag_motor/add_132/n6 , 
        \u_sag_motor/n156 , \u_sag_motor/add_132/n2 , \u_buton/d2/n41 , 
        \u_buton/d2/add_30/n10 , \u_sag_motor/n155 , \u_sag_motor/add_132/n4 , 
        \u_buton/d2/n42 , \u_buton/d2/add_30/n8 , \u_sol_motor/bekle[0] , 
        \u_sol_motor/duty[0] , \u_sol_motor/yon[1] , \u_sol_motor/yon[0] , 
        \u_sol_motor/n141 , \u_sol_motor/n142 , \u_sol_motor/add_132/n30 , 
        \u_sol_motor/n143 , \u_sol_motor/add_132/n28 , \u_sol_motor/n144 , 
        \u_sol_motor/add_132/n26 , \u_sol_motor/n145 , \u_sol_motor/add_132/n24 , 
        \u_sol_motor/n146 , \u_sol_motor/add_132/n22 , \u_sol_motor/n147 , 
        \u_sol_motor/add_132/n20 , \u_sol_motor/n148 , \u_sol_motor/add_132/n18 , 
        \u_sol_motor/n149 , \u_sol_motor/add_132/n16 , \u_sol_motor/n150 , 
        \u_sol_motor/add_132/n14 , \u_sol_motor/n151 , \u_sol_motor/add_132/n12 , 
        \u_sol_motor/n152 , \u_sol_motor/add_132/n10 , \u_sol_motor/n153 , 
        \u_sol_motor/add_132/n8 , \u_sol_motor/n154 , \u_sol_motor/add_132/n6 , 
        \u_sol_motor/n155 , \u_sol_motor/add_132/n4 , \u_buton/d2/n43 , 
        \u_buton/d2/add_30/n6 , \u_buton/d2/n44 , \u_buton/d2/add_30/n4 , 
        \u_buton/d1/n15 , \u_buton/d1/n16 , \u_buton/d1/add_30/n60 , \u_buton/d1/n17 , 
        \u_buton/d1/add_30/n58 , \u_buton/d1/n18 , \u_buton/d1/add_30/n56 , 
        \u_buton/d1/n19 , \u_buton/d1/add_30/n54 , \u_buton/d1/n20 , \u_buton/d1/add_30/n52 , 
        \u_buton/d1/n21 , \u_buton/d1/add_30/n50 , \u_buton/d1/n22 , \u_buton/d1/add_30/n48 , 
        \u_buton/d1/n23 , \u_buton/d1/add_30/n46 , \u_buton/d1/n24 , \u_buton/d1/add_30/n44 , 
        \u_buton/d1/n25 , \u_buton/d1/add_30/n42 , \u_buton/d1/n26 , \u_buton/d1/add_30/n40 , 
        \u_secici/u_mixer/sag_ham[13] , \u_secici/u_mixer/sag_ham[12] , 
        \u_secici/u_mixer/sub_4/add_2/n26 , \u_secici/u_mixer/sag_ham[11] , 
        \u_secici/u_mixer/sub_4/add_2/n24 , \u_secici/u_mixer/sag_ham[10] , 
        \u_secici/u_mixer/sub_4/add_2/n22 , \u_secici/u_mixer/sag_ham[9] , 
        \u_secici/u_mixer/sub_4/add_2/n20 , \u_secici/u_mixer/sag_ham[8] , 
        \u_secici/u_mixer/sub_4/add_2/n18 , \u_secici/u_mixer/sag_ham[7] , 
        \u_secici/u_mixer/sub_4/add_2/n16 , \u_secici/u_mixer/sag_ham[6] , 
        \u_secici/u_mixer/sub_4/add_2/n14 , \u_secici/u_mixer/sag_ham[5] , 
        \u_secici/u_mixer/sub_4/add_2/n12 , \u_secici/u_mixer/sag_ham[4] , 
        \u_secici/u_mixer/sub_4/add_2/n10 , \u_secici/u_mixer/sag_ham[3] , 
        \u_secici/u_mixer/sub_4/add_2/n8 , \u_secici/u_mixer/sag_ham[2] , 
        \u_secici/u_mixer/sub_4/add_2/n6 , \u_secici/u_mixer/sag_ham[1] , 
        \u_secici/u_mixer/sub_4/add_2/n4 , \u_secici/u_mixer/sol_ham[13] , 
        \u_secici/u_mixer/sol_ham[12] , \u_secici/u_mixer/add_3/n26 , \u_secici/u_mixer/sol_ham[11] , 
        \u_secici/u_mixer/add_3/n24 , \u_secici/u_mixer/sol_ham[10] , \u_secici/u_mixer/add_3/n22 , 
        \u_secici/u_mixer/sol_ham[9] , \u_secici/u_mixer/add_3/n20 , \u_secici/u_mixer/sol_ham[8] , 
        \u_secici/u_mixer/add_3/n18 , \u_sol_motor/bekle[1] , \u_sol_motor/bekle[2] , 
        \u_sol_motor/bekle[3] , \u_sol_motor/bekle[4] , \u_sol_motor/bekle[5] , 
        \u_sol_motor/bekle[6] , \u_sol_motor/bekle[7] , \u_sol_motor/bekle[8] , 
        \u_sol_motor/bekle[9] , \u_sol_motor/bekle[10] , \u_sol_motor/bekle[11] , 
        \u_sol_motor/bekle[12] , \u_sol_motor/bekle[13] , \u_sol_motor/bekle[14] , 
        \u_sol_motor/bekle[15] , \u_sol_motor/bekle[16] , \u_sol_motor/duty[1] , 
        \u_sol_motor/duty[2] , \u_sol_motor/duty[3] , \u_sol_motor/duty[4] , 
        \u_sol_motor/duty[5] , \u_sol_motor/duty[6] , \u_sol_motor/duty[7] , 
        \u_sol_motor/duty[8] , \u_sol_motor/duty[9] , \u_sol_motor/duty[10] , 
        \u_sol_motor/duty[11] , \u_kumanda/u_map_x/n176 , \u_kumanda/u_map_x/unary_minus_34/add_3/n20 , 
        \u_secici/u_mixer/sol_ham[7] , \u_secici/u_mixer/add_3/n16 , \u_secici/u_mixer/sol_ham[6] , 
        \u_secici/u_mixer/add_3/n14 , \u_lamba/add_112/n2 , \u_buton/d1/n27 , 
        \u_buton/d1/add_30/n38 , \u_secici/u_mixer/sol_ham[5] , \u_secici/u_mixer/add_3/n12 , 
        \u_secici/u_mixer/sol_ham[4] , \u_secici/u_mixer/add_3/n10 , \u_buton/d1/n28 , 
        \u_buton/d1/add_30/n36 , \u_sag_motor/bekle[0] , \u_sag_motor/duty[0] , 
        \u_sag_motor/yon[1] , \u_sag_motor/yon[0] , \u_secici/u_mixer/sol_ham[3] , 
        \u_secici/u_mixer/add_3/n8 , \u_secici/u_mixer/sol_ham[2] , \u_secici/u_mixer/add_3/n6 , 
        \u_secici/u_mixer/sol_ham[1] , \u_secici/u_mixer/add_3/n4 , \u_kumanda/u_map_y/n173 , 
        \u_kumanda/u_map_y/n174 , \u_kumanda/u_map_y/unary_minus_34/add_3/n24 , 
        \u_kumanda/u_map_y/n175 , \u_kumanda/u_map_y/unary_minus_34/add_3/n22 , 
        \u_kumanda/u_map_y/n176 , \u_kumanda/u_map_y/unary_minus_34/add_3/n20 , 
        \u_kumanda/u_map_y/n177 , \u_kumanda/u_map_y/unary_minus_34/add_3/n18 , 
        \u_buton/d6/n43 , \u_buton/d6/add_30/n6 , \add_30/n16 , \add_30/n14 , 
        \add_30/n12 , \add_30/n10 , \u_buton/d1/n29 , \u_buton/d1/add_30/n34 , 
        \u_buton/d1/n30 , \u_buton/d1/add_30/n32 , \u_buton/d1/n31 , \u_buton/d1/add_30/n30 , 
        \u_buton/d1/n32 , \u_buton/d1/add_30/n28 , \u_buton/d1/n33 , \u_buton/d1/add_30/n26 , 
        \u_buton/d1/n34 , \u_buton/d1/add_30/n24 , \u_buton/d1/n35 , \u_buton/d1/add_30/n22 , 
        \u_buton/d1/n36 , \u_buton/d1/add_30/n20 , \u_buton/d1/n37 , \u_buton/d1/add_30/n18 , 
        \u_buton/d1/n38 , \u_buton/d1/add_30/n16 , \u_buton/d1/n39 , \u_buton/d1/add_30/n14 , 
        \u_buton/d1/n40 , \u_buton/d1/add_30/n12 , \u_buton/d1/n41 , \u_buton/d1/add_30/n10 , 
        \u_buton/d1/n42 , \u_buton/d1/add_30/n8 , \u_buton/d1/n43 , \u_buton/d1/add_30/n6 , 
        \add_30/n8 , \add_30/n6 , \add_30/n4 , \u_kumanda/n204 , \u_kumanda/add_38/n16 , 
        \u_kumanda/n205 , \u_kumanda/add_38/n14 , \u_kumanda/n206 , \u_kumanda/add_38/n12 , 
        \u_kumanda/n207 , \u_kumanda/add_38/n10 , \u_kumanda/n208 , \u_kumanda/add_38/n8 , 
        \u_kumanda/n209 , \u_kumanda/add_38/n6 , \u_kumanda/n210 , \u_kumanda/add_38/n4 , 
        \u_buton/d6/n15 , \u_buton/d6/n16 , \u_buton/d6/add_30/n60 , \u_buton/d6/n17 , 
        \u_buton/d6/add_30/n58 , \u_buton/d6/n18 , \u_buton/d6/add_30/n56 , 
        \u_buton/d6/n19 , \u_buton/d6/add_30/n54 , \u_buton/d6/n20 , \u_buton/d6/add_30/n52 , 
        \u_sag_motor/bekle[1] , \u_sag_motor/bekle[2] , \u_sag_motor/bekle[3] , 
        \u_sag_motor/bekle[4] , \u_sag_motor/bekle[5] , \u_sag_motor/bekle[6] , 
        \u_sag_motor/bekle[7] , \u_sag_motor/bekle[8] , \u_sag_motor/bekle[9] , 
        \u_sag_motor/bekle[10] , \u_sag_motor/bekle[11] , \u_sag_motor/bekle[12] , 
        \u_sag_motor/bekle[13] , \u_sag_motor/bekle[14] , \u_sag_motor/bekle[15] , 
        \u_sag_motor/bekle[16] , \u_sag_motor/duty[1] , \u_sag_motor/duty[2] , 
        \u_sag_motor/duty[3] , \u_sag_motor/duty[4] , \u_sag_motor/duty[5] , 
        \u_sag_motor/duty[6] , \u_sag_motor/duty[7] , \u_sag_motor/duty[8] , 
        \u_sag_motor/duty[9] , \u_sag_motor/duty[10] , \u_sag_motor/duty[11] , 
        \u_kumanda/u_map_x/n177 , \u_kumanda/u_map_x/unary_minus_34/add_3/n18 , 
        \u_buton/d1/n44 , \u_buton/d1/add_30/n4 , \u_buton/d6/n21 , \u_buton/d6/add_30/n50 , 
        \u_lamba/n119 , \u_lamba/add_115/n2 , \u_lamba/s_1hz[0] , \u_lamba/n143 , 
        \u_lamba/add_117/n2 , \u_buton/d6/n22 , \u_buton/d6/add_30/n48 , 
        \u_lamba/n167 , \u_lamba/add_119/n2 , \u_kumanda/u_map_y/scaled[12] , 
        \u_kumanda/u_map_y/scaled[11] , \u_kumanda/u_map_y/scaled[10] , 
        \u_kumanda/u_map_y/scaled[9] , \u_kumanda/u_map_y/scaled[8] , \u_kumanda/u_map_y/scaled[7] , 
        \u_kumanda/u_map_y/scaled[6] , \u_kumanda/u_map_y/scaled[5] , \u_kumanda/u_map_y/scaled[4] , 
        \u_kumanda/u_map_y/scaled[3] , \u_kumanda/u_map_y/scaled[2] , \u_kumanda/u_map_y/scaled[1] , 
        \u_kumanda/u_map_y/scaled[0] , \u_lamba/toplam[0] , \u_lamba/add_55/n2 , 
        \u_buton/d6/n23 , \u_buton/d6/add_30/n46 , \u_lamba/s_4hz[0] , 
        \u_lamba/y_1hz , \u_lamba/s_15hz[0] , \u_lamba/y_4hz , \u_lamba/onceki_buyukluk[0] , 
        \u_lamba/y_15hz , \u_kumanda/u_map_x/n178 , \u_kumanda/u_map_x/unary_minus_34/add_3/n16 , 
        \u_buton/d6/n24 , \u_buton/d6/add_30/n44 , \u_lamba/sub_62/add_2/n2 , 
        \u_lamba/fren_kalan_ms[0] , \u_buton/d6/n25 , \u_buton/d6/add_30/n42 , 
        \u_lamba/s_1hz[1] , \u_lamba/s_1hz[2] , \u_lamba/s_1hz[3] , \u_lamba/s_1hz[4] , 
        \u_lamba/s_1hz[5] , \u_lamba/s_1hz[6] , \u_lamba/s_1hz[7] , \u_lamba/s_1hz[8] , 
        \u_lamba/n416 , \u_lamba/sub_62/add_2/n30 , \u_lamba/n415 , \u_buton/d6/n26 , 
        \u_buton/d6/add_30/n40 , \u_lamba/s_4hz[1] , \u_lamba/s_4hz[2] , 
        \u_lamba/s_4hz[3] , \u_lamba/s_4hz[4] , \u_lamba/s_4hz[5] , \u_lamba/s_4hz[6] , 
        \u_lamba/s_4hz[7] , \u_lamba/s_4hz[8] , \u_lamba/s_15hz[1] , \u_lamba/s_15hz[2] , 
        \u_lamba/s_15hz[3] , \u_lamba/s_15hz[4] , \u_lamba/s_15hz[5] , 
        \u_lamba/s_15hz[6] , \u_lamba/s_15hz[7] , \u_lamba/s_15hz[8] , 
        \u_lamba/onceki_buyukluk[1] , \u_lamba/onceki_buyukluk[2] , \u_lamba/onceki_buyukluk[3] , 
        \u_lamba/onceki_buyukluk[4] , \u_lamba/onceki_buyukluk[5] , \u_lamba/onceki_buyukluk[6] , 
        \u_lamba/onceki_buyukluk[7] , \u_lamba/onceki_buyukluk[8] , \u_lamba/onceki_buyukluk[9] , 
        \u_lamba/onceki_buyukluk[10] , \u_lamba/onceki_buyukluk[11] , \u_lamba/onceki_buyukluk[12] , 
        \u_lamba/onceki_buyukluk[13] , \u_lamba/onceki_buyukluk[14] , \u_lamba/onceki_buyukluk[15] , 
        \u_lamba/onceki_buyukluk[16] , \u_buton/d6/n44 , \u_buton/d6/add_30/n4 , 
        \u_buton/d5/n15 , \u_buton/d5/n16 , \u_buton/d5/add_30/n60 , \u_buton/d5/n17 , 
        \u_buton/d5/add_30/n58 , \u_buton/d5/n18 , \u_buton/d5/add_30/n56 , 
        \u_buton/d5/n19 , \u_buton/d5/add_30/n54 , \u_buton/d5/n20 , \u_buton/d5/add_30/n52 , 
        \u_buton/d5/n21 , \u_buton/d5/add_30/n50 , \u_buton/d5/n22 , \u_buton/d5/add_30/n48 , 
        \u_buton/d5/n23 , \u_buton/d5/add_30/n46 , \u_buton/d5/n24 , \u_buton/d5/add_30/n44 , 
        \u_buton/d5/n25 , \u_buton/d5/add_30/n42 , \u_buton/d5/n26 , \u_buton/d5/add_30/n40 , 
        \u_buton/d5/n27 , \u_buton/d5/add_30/n38 , \u_buton/d5/n28 , \u_buton/d5/add_30/n36 , 
        \u_buton/d5/n29 , \u_buton/d5/add_30/n34 , \u_buton/d5/n30 , \u_buton/d5/add_30/n32 , 
        \u_buton/d5/n31 , \u_buton/d5/add_30/n30 , \u_buton/d5/n32 , \u_buton/d5/add_30/n28 , 
        \u_buton/d5/n33 , \u_buton/d5/add_30/n26 , \u_buton/d5/n34 , \u_buton/d5/add_30/n24 , 
        \u_buton/d5/n35 , \u_buton/d5/add_30/n22 , \u_buton/d5/n36 , \u_buton/d5/add_30/n20 , 
        \u_buton/d5/n37 , \u_buton/d5/add_30/n18 , \add_30/n2 , \u_kumanda/u_map_x/n179 , 
        \u_kumanda/u_map_x/unary_minus_34/add_3/n14 , \u_buton/d6/n27 , 
        \u_buton/d6/add_30/n38 , \u_buton/d6/n28 , \u_buton/d6/add_30/n36 , 
        \u_buton/d6/n29 , \u_buton/d6/add_30/n34 , \u_buton/d6/n30 , \u_buton/d6/add_30/n32 , 
        \u_buton/d6/n31 , \u_buton/d6/add_30/n30 , \u_buton/d6/n32 , \u_buton/d6/add_30/n28 , 
        \u_buton/d6/n33 , \u_buton/d6/add_30/n26 , \u_buton/d6/n34 , \u_buton/d6/add_30/n24 , 
        \u_lamba/fren_kalan_ms[1] , \u_lamba/fren_kalan_ms[2] , \u_lamba/fren_kalan_ms[3] , 
        \u_lamba/fren_kalan_ms[4] , \u_lamba/fren_kalan_ms[5] , \u_lamba/fren_kalan_ms[6] , 
        \u_lamba/fren_kalan_ms[7] , \u_lamba/fren_kalan_ms[8] , \u_lamba/fren_kalan_ms[9] , 
        \u_lamba/fren_kalan_ms[10] , \u_lamba/fren_kalan_ms[11] , \u_lamba/fren_kalan_ms[12] , 
        \u_lamba/fren_kalan_ms[13] , \u_lamba/fren_kalan_ms[14] , \u_lamba/fren_kalan_ms[15] , 
        \u_kumanda/u_map_x/n180 , \u_kumanda/u_map_x/unary_minus_34/add_3/n12 , 
        \u_lamba/tik_sayac[2] , \u_lamba/tik_sayac[3] , \u_lamba/tik_sayac[4] , 
        \u_lamba/tik_sayac[5] , \u_lamba/tik_sayac[6] , \u_lamba/tik_sayac[7] , 
        \u_lamba/tik_sayac[8] , \u_lamba/tik_sayac[9] , \u_lamba/tik_sayac[10] , 
        \u_lamba/tik_sayac[11] , \u_lamba/tik_sayac[12] , \u_lamba/tik_sayac[13] , 
        \u_lamba/tik_sayac[14] , \u_lamba/tik_sayac[15] , \u_lamba/tik_sayac[16] , 
        \u_lamba/tik_sayac[17] , \u_lamba/tik_sayac[18] , \u_lamba/tik_sayac[19] , 
        \u_lamba/tik_sayac[20] , \u_lamba/tik_sayac[21] , \u_lamba/tik_sayac[22] , 
        \u_lamba/tik_sayac[23] , \u_lamba/tik_sayac[24] , \u_lamba/tik_sayac[25] , 
        \u_lamba/tik_sayac[26] , \u_lamba/tik_sayac[27] , \u_lamba/tik_sayac[28] , 
        \u_lamba/tik_sayac[29] , \u_lamba/tik_sayac[30] , \u_lamba/tik_sayac[31] , 
        \u_kumanda/u_map_x/n181 , \u_kumanda/u_map_x/unary_minus_34/add_3/n10 , 
        \u_kumanda/u_map_x/n182 , \u_kumanda/u_map_x/unary_minus_34/add_3/n8 , 
        \u_kumanda/u_map_x/n183 , \u_kumanda/u_map_x/unary_minus_34/add_3/n6 , 
        \u_kumanda/u_map_x/n184 , \u_kumanda/u_map_x/unary_minus_34/add_3/n4 , 
        \u_kumanda/u_cmd_parser/n35 , \u_kumanda/u_cmd_parser/n36 , \u_kumanda/u_cmd_parser/add_10/n26 , 
        \u_kumanda/u_cmd_parser/n37 , \u_kumanda/u_cmd_parser/add_10/n24 , 
        \u_kumanda/u_cmd_parser/n38 , \u_kumanda/u_cmd_parser/add_10/n22 , 
        \u_kumanda/u_cmd_parser/n39 , \u_kumanda/u_cmd_parser/add_10/n20 , 
        \u_kumanda/u_cmd_parser/n40 , \u_kumanda/u_cmd_parser/add_10/n18 , 
        \u_kumanda/u_cmd_parser/n41 , \u_kumanda/u_cmd_parser/add_10/n16 , 
        \u_kumanda/u_cmd_parser/n42 , \u_kumanda/u_cmd_parser/add_10/n14 , 
        \add_28/n38 , n11, \add_28/n36 , \add_28/n34 , n13, \add_28/n32 , 
        \add_28/n30 , n15, \add_28/n28 , \add_28/n26 , n17, \add_28/n24 , 
        n18, \add_28/n22 , \add_28/n20 , n20, \add_28/n18 , \add_28/n16 , 
        \add_28/n14 , \add_28/n12 , \add_28/n10 , \add_28/n8 , \add_28/n6 , 
        \add_28/n4 , \add_30/n20 , \por_say[1] , \por_say[2] , \por_say[3] , 
        \por_say[4] , \por_say[5] , \por_say[6] , \por_say[7] , \por_say[8] , 
        \por_say[9] , \por_say[10] , \por_say[11] , \por_say[12] , \por_say[13] , 
        \por_say[14] , \por_say[15] , \por_say[16] , \por_say[17] , 
        \por_say[18] , \por_say[19] , \por_say[20] , \sol_hiz[2]~FF_brt_9_q , 
        \sol_hiz[1]~FF_brt_8_q , n434, \kademe_carpan[7] , \kademe_carpan[6] , 
        n442, \u_buton/d1/n223 , \u_buton/n23 , \u_buton/d1/n222 , \sol_hiz[0]~FF_brt_7_q , 
        \u_buton/d2/n223 , \u_buton/d2/n222 , \sag_hiz[2]~FF_brt_6_q , 
        \u_buton/d3/n223 , \u_buton/d3/n222 , \sag_hiz[1]~FF_brt_5_q , 
        \u_buton/d4/n223 , \u_buton/d4/n222 , \sag_hiz[0]~FF_brt_4_q , 
        \u_buton/d5/n223 , \u_buton/d5/n222 , \sol_hiz[2]~FF_brt_3_q , 
        \u_buton/d6/n223 , \u_buton/d6/n222 , \sol_hiz[1]~FF_brt_2_q , 
        \u_kumanda/n92 , ceg_net35, \u_kumanda/n178 , \u_kumanda/n514 , 
        \u_kumanda/n351 , ceg_net36, \u_kumanda/n79 , \u_kumanda/u_uart_rx/n504 , 
        ceg_net98, \u_kumanda/u_uart_rx/n168 , ceg_net37, \u_kumanda/u_uart_rx/n549 , 
        \u_kumanda/u_uart_rx/n507 , \u_kumanda/u_uart_rx/n195 , ceg_net69, 
        \sag_hiz[2]~FF_brt_1_q , \u_kumanda/u_map_x/over[10] , \u_kumanda/u_map_x/over[9] , 
        \u_kumanda/u_map_x/over[8] , \u_kumanda/u_map_x/over[7] , \u_kumanda/u_map_x/over[6] , 
        \u_kumanda/u_map_x/over[5] , \u_kumanda/u_map_x/over[4] , \u_kumanda/u_map_x/over[3] , 
        \u_kumanda/u_map_x/over[2] , \u_kumanda/u_map_x/over[1] , \u_kumanda/u_map_x/over[0] , 
        \u_kumanda/u_map_x/n249 , \u_kumanda/u_uart_rx/n170 , \u_kumanda/u_uart_rx/n167 , 
        \u_kumanda/u_uart_rx/n166 , \u_kumanda/u_uart_rx/n165 , \u_kumanda/u_uart_rx/n164 , 
        \u_kumanda/u_uart_rx/n163 , \u_kumanda/u_uart_rx/n162 , \u_kumanda/u_uart_rx/n161 , 
        \u_kumanda/u_uart_rx/n160 , \u_kumanda/u_uart_rx/n194 , \u_kumanda/u_uart_rx/n193 , 
        \u_kumanda/u_map_y/unary_minus_34/n10 , \u_kumanda/u_map_x/unary_minus_34/n17 , 
        \u_kumanda/u_cmd_parser/n254 , ceg_net72, \u_kumanda/u_cmd_parser/n258 , 
        \u_kumanda/u_cmd_parser/n625 , \u_kumanda/u_cmd_parser/n615 , ceg_net74, 
        \u_kumanda/u_cmd_parser/equal_23/n15 , ceg_net93, \u_kumanda/u_cmd_parser/n643 , 
        \u_kumanda/u_cmd_parser/n646 , \u_kumanda/u_cmd_parser/n100 , \u_kumanda/u_cmd_parser/n650 , 
        \u_kumanda/u_cmd_parser/n253 , \u_kumanda/u_cmd_parser/n252 , \u_kumanda/u_cmd_parser/n251 , 
        \u_kumanda/u_cmd_parser/n250 , \u_kumanda/u_cmd_parser/n249 , \u_kumanda/u_cmd_parser/n248 , 
        \u_kumanda/u_cmd_parser/n247 , \u_kumanda/u_cmd_parser/n246 , \u_kumanda/u_cmd_parser/n245 , 
        \u_kumanda/u_cmd_parser/n244 , \u_kumanda/u_cmd_parser/n243 , \u_kumanda/u_cmd_parser/n242 , 
        \u_kumanda/u_cmd_parser/n241 , \u_kumanda/u_cmd_parser/n257 , \u_kumanda/u_cmd_parser/n256 , 
        \u_kumanda/n91 , \u_kumanda/n90 , \u_kumanda/n89 , \u_kumanda/n88 , 
        \u_kumanda/n87 , \u_kumanda/n86 , \u_kumanda/n85 , \u_kumanda/n84 , 
        \u_kumanda/n83 , \u_kumanda/n82 , \u_kumanda/n81 , \u_kumanda/u_map_y/unary_minus_34/n11 , 
        \u_kumanda/u_map_x/n201 , \u_kumanda/u_map_x/n202 , \u_kumanda/u_map_y/unary_minus_34/n12 , 
        \u_kumanda/u_map_y/unary_minus_34/n13 , \u_kumanda/u_map_y/unary_minus_34/n17 , 
        \u_kumanda/u_map_x/n200 , \u_kumanda/u_map_x/n199 , \u_kumanda/u_map_x/n198 , 
        \u_kumanda/u_map_x/n197 , \u_kumanda/u_map_x/n196 , \u_kumanda/u_map_x/n195 , 
        \u_kumanda/u_map_x/n194 , \u_kumanda/u_map_x/n193 , \u_kumanda/u_map_x/n192 , 
        \u_kumanda/u_map_x/n191 , \u_kumanda/u_map_x/n190 , \u_kumanda/u_map_y/unary_minus_34/n14 , 
        \u_kumanda/u_map_y/unary_minus_34/n15 , \u_kumanda/u_map_y/unary_minus_34/n16 , 
        \u_kumanda/u_map_y/n201 , \u_kumanda/u_map_y/n202 , \u_secici/gaz[0] , 
        \u_secici/direksiyon[0] , \u_kumanda/u_map_y/n200 , \u_kumanda/u_map_y/n199 , 
        \u_kumanda/u_map_y/n198 , \u_kumanda/u_map_y/n197 , \u_kumanda/u_map_y/n196 , 
        \u_kumanda/u_map_y/n195 , \u_kumanda/u_map_y/n194 , \u_kumanda/u_map_y/n193 , 
        \u_kumanda/u_map_y/n192 , \u_kumanda/u_map_y/n191 , \u_kumanda/u_map_y/n190 , 
        \u_kumanda/n78 , \u_kumanda/n77 , \u_kumanda/n76 , \u_kumanda/n75 , 
        \u_kumanda/n74 , \u_kumanda/n73 , \u_kumanda/n72 , \u_kumanda/n71 , 
        \u_kumanda/n70 , \u_kumanda/n69 , \u_kumanda/n68 , \u_secici/sag_c[0] , 
        buton_basili, \u_secici/sol_c[1] , \u_secici/sol_c[0] , \u_kumanda/u_map_x/unary_minus_34/n6 , 
        \u_secici/sag_c[1] , \u_secici/sag_c[2] , \u_secici/sag_c[3] , 
        \u_secici/sag_c[4] , \u_secici/sag_c[5] , \u_secici/sag_c[6] , 
        \u_secici/sag_c[7] , \u_secici/sag_c[8] , \u_secici/sag_c[9] , 
        \u_secici/sag_c[10] , \u_secici/sag_c[11] , \u_secici/n290 , \u_secici/sol_c[2] , 
        \u_secici/sol_c[3] , \u_secici/sol_c[4] , \u_secici/sol_c[5] , 
        \u_secici/sol_c[6] , \u_secici/sol_c[7] , \u_secici/sol_c[8] , 
        \u_secici/sol_c[9] , \u_secici/sol_c[10] , \u_secici/sol_c[11] , 
        \u_kumanda/u_map_x/unary_minus_34/n7 , \u_sol_motor/n219 , ceg_net79, 
        \u_sol_motor/hedef_duty[0] , \u_sol_motor/equal_13/n23 , \u_sol_motor/n193 , 
        ceg_net80, \u_sol_motor/n222 , \u_sol_motor/n225 , \u_sol_motor/n194 , 
        \u_secici/gaz[15] , \u_secici/u_mixer/sub_4/n5 , \sag_hiz[0]~FF_brt_0_q , 
        \u_secici/gaz[11] , \u_secici/u_mixer/sub_4/n7 , \u_secici/gaz[10] , 
        \u_secici/u_mixer/sub_4/n8 , \u_secici/gaz[9] , \u_secici/u_mixer/sub_4/n9 , 
        \u_secici/gaz[8] , \u_secici/u_mixer/sub_4/n10 , \u_secici/gaz[7] , 
        \u_secici/u_mixer/sub_4/n11 , \u_secici/gaz[6] , \u_secici/u_mixer/sub_4/n12 , 
        \u_secici/gaz[5] , \u_secici/u_mixer/sub_4/n13 , \u_secici/gaz[4] , 
        \u_secici/u_mixer/sub_4/n14 , \u_secici/gaz[3] , \u_secici/u_mixer/sub_4/n15 , 
        \u_secici/gaz[2] , \u_secici/u_mixer/sub_4/n16 , \u_secici/gaz[1] , 
        \u_sol_motor/n218 , \u_sol_motor/n217 , \u_sol_motor/n216 , \u_sol_motor/n215 , 
        \u_sol_motor/n214 , \u_sol_motor/n213 , \u_sol_motor/n212 , \u_sol_motor/n211 , 
        \u_sol_motor/n210 , \u_sol_motor/n209 , \u_sol_motor/n208 , \u_sol_motor/n207 , 
        \u_sol_motor/n206 , \u_sol_motor/n205 , \u_sol_motor/n204 , \u_sol_motor/n203 , 
        \u_sol_motor/hedef_duty[1] , \u_sol_motor/hedef_duty[2] , \u_sol_motor/hedef_duty[3] , 
        \u_sol_motor/hedef_duty[4] , \u_sol_motor/hedef_duty[5] , \u_sol_motor/hedef_duty[6] , 
        \u_sol_motor/hedef_duty[7] , \u_sol_motor/hedef_duty[8] , \u_sol_motor/hedef_duty[9] , 
        \u_sol_motor/hedef_duty[10] , \u_sol_motor/hedef_duty[11] , \u_kumanda/u_map_x/unary_minus_34/n8 , 
        \u_sag_motor/n219 , ceg_net82, \u_sag_motor/hedef_duty[0] , \u_sag_motor/n193 , 
        ceg_net83, \u_sag_motor/n222 , \u_sag_motor/n225 , \u_sag_motor/n194 , 
        \u_secici/direksiyon[1] , \u_kumanda/u_map_y/unary_minus_34/n6 , 
        \u_kumanda/u_map_y/unary_minus_34/n7 , \u_kumanda/u_map_y/unary_minus_34/n8 , 
        \u_kumanda/u_map_y/unary_minus_34/n9 , \u_sag_motor/n218 , \u_sag_motor/n217 , 
        \u_sag_motor/n216 , \u_sag_motor/n215 , \u_sag_motor/n214 , \u_sag_motor/n213 , 
        \u_sag_motor/n212 , \u_sag_motor/n211 , \u_sag_motor/n210 , \u_sag_motor/n209 , 
        \u_sag_motor/n208 , \u_sag_motor/n207 , \u_sag_motor/n206 , \u_sag_motor/n205 , 
        \u_sag_motor/n204 , \u_sag_motor/n203 , \u_sag_motor/hedef_duty[1] , 
        \u_sag_motor/hedef_duty[2] , \u_sag_motor/hedef_duty[3] , \u_sag_motor/hedef_duty[4] , 
        \u_sag_motor/hedef_duty[5] , \u_sag_motor/hedef_duty[6] , \u_sag_motor/hedef_duty[7] , 
        \u_sag_motor/hedef_duty[8] , \u_sag_motor/hedef_duty[9] , \u_sag_motor/hedef_duty[10] , 
        \u_sag_motor/hedef_duty[11] , \u_kumanda/u_map_x/unary_minus_34/n9 , 
        \u_lamba/equal_3/n63 , \u_kumanda/u_map_y/over[10] , \u_kumanda/u_map_y/over[9] , 
        \u_kumanda/u_map_y/over[8] , \u_kumanda/u_map_y/over[7] , \u_kumanda/u_map_y/over[6] , 
        \u_kumanda/u_map_y/over[5] , \u_kumanda/u_map_y/over[4] , \u_kumanda/u_map_y/over[3] , 
        \u_kumanda/u_map_y/over[2] , \u_kumanda/u_map_y/over[1] , \u_kumanda/u_map_y/over[0] , 
        \u_kumanda/u_map_y/n249 , \u_lamba/n154 , \u_lamba/n679 , \u_lamba/n178 , 
        \u_lamba/n680 , \u_lamba/n681 , \u_kumanda/u_map_x/unary_minus_34/n10 , 
        \u_lamba/n413 , \u_lamba/n836 , \u_lamba/n541 , \u_lamba/n544 , 
        \u_lamba/n546 , \u_lamba/geri , \u_lamba/equal_73/n3 , \u_lamba/n129 , 
        \u_lamba/n128 , \u_lamba/n126 , \u_lamba/n125 , \u_lamba/n124 , 
        \u_lamba/n123 , \u_lamba/n122 , \u_lamba/n153 , \u_lamba/n152 , 
        \u_lamba/n151 , \u_lamba/n150 , \u_lamba/n149 , \u_lamba/n148 , 
        \u_lamba/n177 , \u_lamba/n176 , \u_lamba/n175 , \u_lamba/n172 , 
        \u_lamba/n170 , \u_lamba/buyukluk[1] , \u_lamba/buyukluk[2] , 
        \u_lamba/buyukluk[3] , \u_lamba/buyukluk[4] , \u_lamba/buyukluk[5] , 
        \u_lamba/buyukluk[6] , \u_lamba/buyukluk[7] , \u_lamba/buyukluk[8] , 
        \u_lamba/buyukluk[9] , \u_lamba/buyukluk[10] , \u_lamba/buyukluk[11] , 
        \u_lamba/buyukluk[12] , \u_lamba/buyukluk[13] , \u_lamba/buyukluk[14] , 
        \u_lamba/buyukluk[15] , \u_lamba/buyukluk[16] , \u_kumanda/u_map_x/unary_minus_34/n11 , 
        \u_lamba/n462 , ceg_net52, \u_lamba/n460 , \u_lamba/n459 , \u_lamba/n458 , 
        \u_lamba/n457 , \u_lamba/n456 , \u_lamba/n536 , \u_lamba/duruyor , 
        \u_kumanda/u_map_x/unary_minus_34/n12 , \u_lamba/n6 , \u_kumanda/u_map_x/unary_minus_34/n13 , 
        \u_kumanda/u_map_x/unary_minus_34/n14 , \u_kumanda/u_map_x/unary_minus_34/n15 , 
        \u_kumanda/u_map_x/unary_minus_34/n16 , n2064, n2065, n2066, 
        n2067, n2068, n2069, n2070, n2071, n2072, n2073, n2074, 
        n2075, n2076, n2077, n2078, n2079, n2089, n2090, n2091, 
        n2092, n2093, n2094, n2095, n2096, n2097, n2098, n2099, 
        n2100, n2101, n2102, n2103, n2104, n2105, n2106, n2107, 
        n2108, n2109, n2110, n2111, n2112, n2113, n2114, n2115, 
        n2116, n2117, n2118, n2119, n2120, n2121, n2122, n2123, 
        n2124, n2125, n2126, n2127, n2128, n2129, n2130, n2131, 
        n2132, n2133, n2134, n2135, n2136, n2137, n2138, n2139, 
        n2140, n2141, n2142, n2143, n2144, n2145, n2146, n2147, 
        n2148, n2149, n2150, n2151, n2152, n2153, n2154, n2155, 
        n2156, n2157, n2158, n2159, n2160, n2161, n2162, n2163, 
        n2164, n2165, n2166, n2167, n2168, n2169, n2170, n2171, 
        n2172, n2173, n2174, n2175, n2176, n2177, n2178, n2179, 
        n2180, n2181, n2182, n2183, n2184, n2185, n2186, n2187, 
        n2188, n2189, n2190, n2191, n2192, n2193, n2194, n2195, 
        n2196, n2197, n2198, n2199, n2200, n2201, n2202, n2203, 
        n2204, n2205, n2206, n2207, n2208, n2209, n2210, n2211, 
        n2212, n2213, n2214, n2215, n2216, n2217, n2218, n2219, 
        n2220, n2221, n2222, n2223, n2224, n2225, n2226, n2227, 
        n2228, n2229, n2230, n2231, n2232, n2233, n2234, n2235, 
        n2236, n2237, n2238, n2239, n2240, n2241, n2242, n2243, 
        n2244, n2245, n2246, n2247, n2248, n2249, n2250, n2251, 
        n2252, n2253, n2254, n2255, n2256, n2257, n2258, n2259, 
        n2260, n2261, n2262, n2263, n2264, n2265, n2266, n2267, 
        n2268, n2269, n2270, n2271, n2272, n2273, n2274, n2275, 
        n2276, n2277, n2278, n2279, n2280, n2281, n2282, n2283, 
        n2284, n2285, n2286, n2287, n2288, n2289, n2290, n2291, 
        n2292, n2293, n2294, n2295, n2296, n2297, n2298, n2299, 
        n2300, n2301, n2302, n2303, n2304, n2305, n2306, n2307, 
        n2308, n2309, n2310, n2311, n2312, n2313, n2314, n2315, 
        n2316, n2317, n2318, n2319, n2320, n2321, n2322, n2323, 
        n2324, n2325, n2326, n2327, n2328, n2329, n2330, n2331, 
        n2332, n2333, n2334, n2335, n2336, n2337, n2338, n2339, 
        n2340, n2341, n2342, n2343, n2344, n2345, n2346, n2347, 
        n2348, n2349, n2350, n2351, n2352, n2353, n2354, n2355, 
        n2356, n2357, n2358, n2359, n2360, n2361, n2362, n2363, 
        n2364, n2365, n2366, n2367, n2368, n2369, n2370, n2371, 
        n2372, n2373, n2374, n2375, n2376, n2377, n2378, n2379, 
        n2380, n2381, n2382, n2383, n2384, n2385, n2386, n2387, 
        n2388, n2389, n2390, n2391, n2392, n2393, n2394, n2395, 
        n2396, n2397, n2398, n2399, n2400, n2401, n2402, n2403, 
        n2404, n2405, n2406, n2407, n2408, n2409, n2410, n2411, 
        n2412, n2413, n2414, n2415, n2416, n2417, n2418, n2419, 
        n2420, n2421, n2422, n2423, n2424, n2425, n2426, n2427, 
        n2428, n2429, n2430, n2431, n2432, n2433, n2434, n2435, 
        n2436, n2437, n2438, n2439, n2440, n2441, n2442, n2443, 
        n2444, n2445, n2446, n2447, n2448, n2449, n2450, n2451, 
        n2452, n2453, n2454, n2455, n2456, n2457, n2458, n2459, 
        n2460, n2461, n2462, n2463, n2464, n2465, n2466, n2467, 
        n2468, n2469, n2470, n2471, n2472, n2473, n2474, n2475, 
        n2476, n2477, n2478, n2479, n2480, n2481, n2482, n2483, 
        n2484, n2485, n2486, n2487, n2488, n2489, n2490, n2491, 
        n2492, n2493, n2494, n2495, n2496, n2497, n2498, n2499;
    
    EFX_FF \pwm_sayac[0]~FF  (.D(\pwm_sayac[0] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(n76), .Q(\pwm_sayac[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[0]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[0]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[0]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[0]~FF .D_POLARITY = 1'b0;
    defparam \pwm_sayac[0]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[0]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[0]~FF  (.D(\por_say[0] ), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[0]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[0]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[0]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[0]~FF .D_POLARITY = 1'b0;
    defparam \por_say[0]~FF .SR_SYNC = 1'b1;
    defparam \por_say[0]~FF .SR_VALUE = 1'b0;
    defparam \por_say[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \pwm_sayac[1]~FF  (.D(n89), .CE(1'b1), .CLK(\clk_50~O ), .SR(n76), 
           .Q(\pwm_sayac[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[1]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[1]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[1]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[1]~FF .D_POLARITY = 1'b1;
    defparam \pwm_sayac[1]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[1]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \pwm_sayac[2]~FF  (.D(n88), .CE(1'b1), .CLK(\clk_50~O ), .SR(n76), 
           .Q(\pwm_sayac[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[2]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[2]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[2]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[2]~FF .D_POLARITY = 1'b1;
    defparam \pwm_sayac[2]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[2]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \pwm_sayac[3]~FF  (.D(n87), .CE(1'b1), .CLK(\clk_50~O ), .SR(n76), 
           .Q(\pwm_sayac[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[3]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[3]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[3]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[3]~FF .D_POLARITY = 1'b1;
    defparam \pwm_sayac[3]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[3]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \pwm_sayac[4]~FF  (.D(n86), .CE(1'b1), .CLK(\clk_50~O ), .SR(n76), 
           .Q(\pwm_sayac[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[4]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[4]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[4]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[4]~FF .D_POLARITY = 1'b1;
    defparam \pwm_sayac[4]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[4]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \pwm_sayac[5]~FF  (.D(n85), .CE(1'b1), .CLK(\clk_50~O ), .SR(n76), 
           .Q(\pwm_sayac[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[5]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[5]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[5]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[5]~FF .D_POLARITY = 1'b1;
    defparam \pwm_sayac[5]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[5]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \pwm_sayac[6]~FF  (.D(n84), .CE(1'b1), .CLK(\clk_50~O ), .SR(n76), 
           .Q(\pwm_sayac[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[6]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[6]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[6]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[6]~FF .D_POLARITY = 1'b1;
    defparam \pwm_sayac[6]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[6]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \pwm_sayac[7]~FF  (.D(n83), .CE(1'b1), .CLK(\clk_50~O ), .SR(n76), 
           .Q(\pwm_sayac[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[7]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[7]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[7]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[7]~FF .D_POLARITY = 1'b1;
    defparam \pwm_sayac[7]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[7]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \pwm_sayac[8]~FF  (.D(n82), .CE(1'b1), .CLK(\clk_50~O ), .SR(n76), 
           .Q(\pwm_sayac[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[8]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[8]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[8]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[8]~FF .D_POLARITY = 1'b1;
    defparam \pwm_sayac[8]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[8]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \pwm_sayac[9]~FF  (.D(n81), .CE(1'b1), .CLK(\clk_50~O ), .SR(n76), 
           .Q(\pwm_sayac[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[9]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[9]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[9]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[9]~FF .D_POLARITY = 1'b1;
    defparam \pwm_sayac[9]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[9]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \pwm_sayac[10]~FF  (.D(n80), .CE(1'b1), .CLK(\clk_50~O ), .SR(n76), 
           .Q(\pwm_sayac[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[10]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[10]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[10]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[10]~FF .D_POLARITY = 1'b1;
    defparam \pwm_sayac[10]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[10]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \pwm_sayac[11]~FF  (.D(n79), .CE(1'b1), .CLK(\clk_50~O ), .SR(n76), 
           .Q(\pwm_sayac[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(78)
    defparam \pwm_sayac[11]~FF .CLK_POLARITY = 1'b1;
    defparam \pwm_sayac[11]~FF .CE_POLARITY = 1'b1;
    defparam \pwm_sayac[11]~FF .SR_POLARITY = 1'b1;
    defparam \pwm_sayac[11]~FF .D_POLARITY = 1'b1;
    defparam \pwm_sayac[11]~FF .SR_SYNC = 1'b1;
    defparam \pwm_sayac[11]~FF .SR_VALUE = 1'b0;
    defparam \pwm_sayac[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[2]~FF  (.D(\u_buton/d1/n44 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[2]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[2]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[2]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[3]~FF  (.D(\u_buton/d1/n43 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[3]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[3]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[3]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \hiz_kademe[0]~FF  (.D(\hiz_kademe[0] ), .CE(\u_buton/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\hiz_kademe[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(68)
    defparam \hiz_kademe[0]~FF .CLK_POLARITY = 1'b1;
    defparam \hiz_kademe[0]~FF .CE_POLARITY = 1'b1;
    defparam \hiz_kademe[0]~FF .SR_POLARITY = 1'b0;
    defparam \hiz_kademe[0]~FF .D_POLARITY = 1'b0;
    defparam \hiz_kademe[0]~FF .SR_SYNC = 1'b1;
    defparam \hiz_kademe[0]~FF .SR_VALUE = 1'b0;
    defparam \hiz_kademe[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/hiz_onceki~FF  (.D(\u_buton/d6/kararli ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_buton/hiz_onceki )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(68)
    defparam \u_buton/hiz_onceki~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/hiz_onceki~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/hiz_onceki~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/hiz_onceki~FF .D_POLARITY = 1'b1;
    defparam \u_buton/hiz_onceki~FF .SR_SYNC = 1'b1;
    defparam \u_buton/hiz_onceki~FF .SR_VALUE = 1'b0;
    defparam \u_buton/hiz_onceki~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/s2~FF  (.D(\u_buton/d1/s1 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d1/s2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d1/s2~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/s2~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/s2~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d1/s2~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/s2~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/s2~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/s2~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[0]~FF  (.D(\u_buton/d1/counter[0] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[0]~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d1/counter[0]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[0]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[1]~FF  (.D(\u_buton/d1/n45 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[1]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[1]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[1]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/kararli~FF  (.D(\u_buton/d1/s2 ), .CE(\u_buton/d1/n222 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_buton/d1/kararli )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/kararli~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/kararli~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/kararli~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d1/kararli~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/kararli~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/kararli~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/kararli~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[4]~FF  (.D(\u_buton/d1/n42 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[4]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[4]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[4]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/s1~FF  (.D(btn_ileri_n), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d1/s1 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d1/s1~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/s1~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/s1~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d1/s1~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d1/s1~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/s1~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/s1~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[5]~FF  (.D(\u_buton/d1/n41 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[5]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[5]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[5]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[6]~FF  (.D(\u_buton/d1/n40 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[6]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[6]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[6]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[7]~FF  (.D(\u_buton/d1/n39 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[7]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[7]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[7]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[8]~FF  (.D(\u_buton/d1/n38 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[8]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[8]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[8]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[9]~FF  (.D(\u_buton/d1/n37 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[9]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[9]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[9]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[10]~FF  (.D(\u_buton/d1/n36 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[10]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[10]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[10]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[11]~FF  (.D(\u_buton/d1/n35 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[11]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[11]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[11]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[12]~FF  (.D(\u_buton/d1/n34 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[12]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[12]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[12]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[12]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[13]~FF  (.D(\u_buton/d1/n33 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[13]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[13]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[13]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[13]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[13]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[14]~FF  (.D(\u_buton/d1/n32 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[14]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[14]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[14]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[14]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[14]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[15]~FF  (.D(\u_buton/d1/n31 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[15]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[15]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[15]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[15]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[15]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[16]~FF  (.D(\u_buton/d1/n30 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[16]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[16]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[16]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[16]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[16]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[16]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[17]~FF  (.D(\u_buton/d1/n29 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[17] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[17]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[17]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[17]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[17]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[17]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[17]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[17]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[18]~FF  (.D(\u_buton/d1/n28 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[18] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[18]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[18]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[18]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[18]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[18]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[18]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[18]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[19]~FF  (.D(\u_buton/d1/n27 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[19] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[19]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[19]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[19]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[19]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[19]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[19]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[19]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[20]~FF  (.D(\u_buton/d1/n26 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[20] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[20]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[20]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[20]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[20]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[20]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[20]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[20]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[21]~FF  (.D(\u_buton/d1/n25 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[21] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[21]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[21]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[21]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[21]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[21]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[21]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[21]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[22]~FF  (.D(\u_buton/d1/n24 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[22] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[22]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[22]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[22]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[22]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[22]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[22]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[22]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[23]~FF  (.D(\u_buton/d1/n23 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[23] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[23]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[23]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[23]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[23]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[23]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[23]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[23]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[24]~FF  (.D(\u_buton/d1/n22 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[24] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[24]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[24]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[24]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[24]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[24]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[24]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[24]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[25]~FF  (.D(\u_buton/d1/n21 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[25] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[25]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[25]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[25]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[25]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[25]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[25]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[25]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[26]~FF  (.D(\u_buton/d1/n20 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[26] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[26]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[26]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[26]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[26]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[26]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[26]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[26]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[27]~FF  (.D(\u_buton/d1/n19 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[27] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[27]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[27]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[27]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[27]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[27]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[27]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[27]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[28]~FF  (.D(\u_buton/d1/n18 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[28] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[28]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[28]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[28]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[28]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[28]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[28]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[28]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[29]~FF  (.D(\u_buton/d1/n17 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[29] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[29]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[29]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[29]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[29]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[29]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[29]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[29]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[30]~FF  (.D(\u_buton/d1/n16 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[30] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[30]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[30]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[30]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[30]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[30]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[30]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[30]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d1/counter[31]~FF  (.D(\u_buton/d1/n15 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d1/n223 ), .Q(\u_buton/d1/counter[31] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d1/counter[31]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[31]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[31]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[31]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d1/counter[31]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d1/counter[31]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d1/counter[31]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[3]~FF  (.D(\u_buton/d2/n43 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[3]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[3]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[3]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[2]~FF  (.D(\u_buton/d2/n44 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[2]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[2]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[2]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/s2~FF  (.D(\u_buton/d2/s1 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d2/s2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d2/s2~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/s2~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/s2~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d2/s2~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/s2~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/s2~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/s2~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[0]~FF  (.D(\u_buton/d2/counter[0] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[0]~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d2/counter[0]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[0]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[1]~FF  (.D(\u_buton/d2/n45 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[1]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[1]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[1]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/kararli~FF  (.D(\u_buton/d2/s2 ), .CE(\u_buton/d2/n222 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_buton/d2/kararli )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/kararli~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/kararli~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/kararli~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d2/kararli~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/kararli~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/kararli~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/kararli~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[4]~FF  (.D(\u_buton/d2/n42 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[4]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[4]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[4]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/s1~FF  (.D(btn_geri_n), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d2/s1 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d2/s1~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/s1~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/s1~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d2/s1~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d2/s1~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/s1~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/s1~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[5]~FF  (.D(\u_buton/d2/n41 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[5]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[5]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[5]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[6]~FF  (.D(\u_buton/d2/n40 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[6]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[6]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[6]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[7]~FF  (.D(\u_buton/d2/n39 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[7]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[7]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[7]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[8]~FF  (.D(\u_buton/d2/n38 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[8]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[8]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[8]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[9]~FF  (.D(\u_buton/d2/n37 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[9]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[9]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[9]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[10]~FF  (.D(\u_buton/d2/n36 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[10]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[10]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[10]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[11]~FF  (.D(\u_buton/d2/n35 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[11]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[11]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[11]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[12]~FF  (.D(\u_buton/d2/n34 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[12]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[12]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[12]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[12]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[13]~FF  (.D(\u_buton/d2/n33 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[13]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[13]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[13]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[13]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[13]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[14]~FF  (.D(\u_buton/d2/n32 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[14]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[14]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[14]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[14]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[14]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[15]~FF  (.D(\u_buton/d2/n31 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[15]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[15]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[15]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[15]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[15]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[16]~FF  (.D(\u_buton/d2/n30 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[16]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[16]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[16]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[16]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[16]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[16]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[17]~FF  (.D(\u_buton/d2/n29 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[17] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[17]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[17]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[17]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[17]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[17]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[17]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[17]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[18]~FF  (.D(\u_buton/d2/n28 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[18] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[18]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[18]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[18]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[18]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[18]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[18]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[18]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[19]~FF  (.D(\u_buton/d2/n27 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[19] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[19]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[19]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[19]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[19]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[19]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[19]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[19]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[20]~FF  (.D(\u_buton/d2/n26 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[20] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[20]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[20]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[20]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[20]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[20]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[20]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[20]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[21]~FF  (.D(\u_buton/d2/n25 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[21] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[21]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[21]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[21]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[21]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[21]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[21]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[21]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[22]~FF  (.D(\u_buton/d2/n24 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[22] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[22]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[22]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[22]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[22]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[22]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[22]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[22]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[23]~FF  (.D(\u_buton/d2/n23 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[23] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[23]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[23]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[23]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[23]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[23]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[23]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[23]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[24]~FF  (.D(\u_buton/d2/n22 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[24] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[24]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[24]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[24]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[24]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[24]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[24]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[24]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[25]~FF  (.D(\u_buton/d2/n21 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[25] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[25]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[25]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[25]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[25]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[25]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[25]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[25]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[26]~FF  (.D(\u_buton/d2/n20 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[26] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[26]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[26]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[26]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[26]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[26]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[26]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[26]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[27]~FF  (.D(\u_buton/d2/n19 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[27] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[27]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[27]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[27]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[27]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[27]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[27]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[27]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[28]~FF  (.D(\u_buton/d2/n18 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[28] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[28]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[28]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[28]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[28]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[28]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[28]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[28]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[29]~FF  (.D(\u_buton/d2/n17 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[29] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[29]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[29]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[29]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[29]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[29]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[29]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[29]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[30]~FF  (.D(\u_buton/d2/n16 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[30] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[30]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[30]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[30]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[30]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[30]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[30]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[30]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d2/counter[31]~FF  (.D(\u_buton/d2/n15 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d2/n223 ), .Q(\u_buton/d2/counter[31] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d2/counter[31]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[31]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[31]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[31]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d2/counter[31]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d2/counter[31]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d2/counter[31]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[3]~FF  (.D(\u_buton/d3/n43 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[3]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[3]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[3]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[2]~FF  (.D(\u_buton/d3/n44 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[2]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[2]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[2]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/s2~FF  (.D(\u_buton/d3/s1 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d3/s2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d3/s2~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/s2~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/s2~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d3/s2~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/s2~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/s2~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/s2~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[0]~FF  (.D(\u_buton/d3/counter[0] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[0]~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d3/counter[0]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[0]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[1]~FF  (.D(\u_buton/d3/n45 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[1]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[1]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[1]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/kararli~FF  (.D(\u_buton/d3/s2 ), .CE(\u_buton/d3/n222 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_buton/d3/kararli )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/kararli~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/kararli~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/kararli~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d3/kararli~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/kararli~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/kararli~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/kararli~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[4]~FF  (.D(\u_buton/d3/n42 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[4]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[4]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[4]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/s1~FF  (.D(btn_sol_n), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d3/s1 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d3/s1~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/s1~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/s1~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d3/s1~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d3/s1~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/s1~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/s1~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[5]~FF  (.D(\u_buton/d3/n41 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[5]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[5]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[5]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[6]~FF  (.D(\u_buton/d3/n40 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[6]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[6]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[6]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[7]~FF  (.D(\u_buton/d3/n39 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[7]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[7]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[7]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[8]~FF  (.D(\u_buton/d3/n38 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[8]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[8]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[8]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[9]~FF  (.D(\u_buton/d3/n37 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[9]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[9]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[9]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[10]~FF  (.D(\u_buton/d3/n36 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[10]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[10]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[10]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[11]~FF  (.D(\u_buton/d3/n35 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[11]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[11]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[11]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[12]~FF  (.D(\u_buton/d3/n34 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[12]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[12]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[12]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[12]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[13]~FF  (.D(\u_buton/d3/n33 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[13]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[13]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[13]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[13]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[13]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[14]~FF  (.D(\u_buton/d3/n32 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[14]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[14]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[14]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[14]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[14]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[15]~FF  (.D(\u_buton/d3/n31 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[15]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[15]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[15]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[15]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[15]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[16]~FF  (.D(\u_buton/d3/n30 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[16]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[16]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[16]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[16]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[16]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[16]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[17]~FF  (.D(\u_buton/d3/n29 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[17] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[17]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[17]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[17]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[17]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[17]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[17]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[17]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[18]~FF  (.D(\u_buton/d3/n28 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[18] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[18]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[18]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[18]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[18]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[18]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[18]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[18]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[19]~FF  (.D(\u_buton/d3/n27 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[19] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[19]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[19]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[19]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[19]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[19]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[19]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[19]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[20]~FF  (.D(\u_buton/d3/n26 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[20] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[20]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[20]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[20]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[20]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[20]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[20]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[20]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[21]~FF  (.D(\u_buton/d3/n25 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[21] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[21]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[21]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[21]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[21]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[21]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[21]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[21]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[22]~FF  (.D(\u_buton/d3/n24 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[22] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[22]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[22]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[22]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[22]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[22]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[22]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[22]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[23]~FF  (.D(\u_buton/d3/n23 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[23] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[23]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[23]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[23]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[23]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[23]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[23]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[23]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[24]~FF  (.D(\u_buton/d3/n22 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[24] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[24]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[24]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[24]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[24]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[24]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[24]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[24]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[25]~FF  (.D(\u_buton/d3/n21 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[25] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[25]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[25]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[25]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[25]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[25]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[25]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[25]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[26]~FF  (.D(\u_buton/d3/n20 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[26] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[26]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[26]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[26]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[26]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[26]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[26]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[26]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[27]~FF  (.D(\u_buton/d3/n19 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[27] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[27]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[27]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[27]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[27]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[27]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[27]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[27]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[28]~FF  (.D(\u_buton/d3/n18 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[28] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[28]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[28]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[28]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[28]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[28]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[28]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[28]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[29]~FF  (.D(\u_buton/d3/n17 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[29] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[29]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[29]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[29]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[29]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[29]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[29]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[29]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[30]~FF  (.D(\u_buton/d3/n16 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[30] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[30]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[30]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[30]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[30]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[30]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[30]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[30]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d3/counter[31]~FF  (.D(\u_buton/d3/n15 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d3/n223 ), .Q(\u_buton/d3/counter[31] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d3/counter[31]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[31]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[31]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[31]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d3/counter[31]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d3/counter[31]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d3/counter[31]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[3]~FF  (.D(\u_buton/d4/n43 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[3]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[3]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[3]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[2]~FF  (.D(\u_buton/d4/n44 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[2]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[2]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[2]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/s2~FF  (.D(\u_buton/d4/s1 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d4/s2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d4/s2~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/s2~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/s2~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d4/s2~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/s2~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/s2~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/s2~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[0]~FF  (.D(\u_buton/d4/counter[0] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[0]~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d4/counter[0]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[0]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[1]~FF  (.D(\u_buton/d4/n45 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[1]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[1]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[1]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/kararli~FF  (.D(\u_buton/d4/s2 ), .CE(\u_buton/d4/n222 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_buton/d4/kararli )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/kararli~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/kararli~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/kararli~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d4/kararli~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/kararli~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/kararli~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/kararli~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[4]~FF  (.D(\u_buton/d4/n42 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[4]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[4]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[4]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/s1~FF  (.D(btn_sag_n), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d4/s1 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d4/s1~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/s1~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/s1~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d4/s1~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d4/s1~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/s1~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/s1~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[5]~FF  (.D(\u_buton/d4/n41 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[5]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[5]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[5]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[6]~FF  (.D(\u_buton/d4/n40 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[6]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[6]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[6]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[7]~FF  (.D(\u_buton/d4/n39 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[7]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[7]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[7]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[8]~FF  (.D(\u_buton/d4/n38 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[8]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[8]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[8]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[9]~FF  (.D(\u_buton/d4/n37 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[9]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[9]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[9]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[10]~FF  (.D(\u_buton/d4/n36 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[10]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[10]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[10]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[11]~FF  (.D(\u_buton/d4/n35 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[11]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[11]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[11]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[12]~FF  (.D(\u_buton/d4/n34 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[12]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[12]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[12]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[12]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[13]~FF  (.D(\u_buton/d4/n33 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[13]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[13]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[13]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[13]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[13]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[14]~FF  (.D(\u_buton/d4/n32 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[14]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[14]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[14]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[14]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[14]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[15]~FF  (.D(\u_buton/d4/n31 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[15]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[15]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[15]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[15]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[15]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[16]~FF  (.D(\u_buton/d4/n30 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[16]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[16]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[16]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[16]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[16]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[16]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[17]~FF  (.D(\u_buton/d4/n29 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[17] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[17]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[17]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[17]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[17]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[17]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[17]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[17]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[18]~FF  (.D(\u_buton/d4/n28 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[18] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[18]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[18]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[18]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[18]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[18]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[18]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[18]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[19]~FF  (.D(\u_buton/d4/n27 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[19] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[19]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[19]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[19]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[19]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[19]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[19]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[19]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[20]~FF  (.D(\u_buton/d4/n26 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[20] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[20]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[20]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[20]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[20]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[20]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[20]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[20]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[21]~FF  (.D(\u_buton/d4/n25 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[21] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[21]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[21]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[21]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[21]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[21]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[21]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[21]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[22]~FF  (.D(\u_buton/d4/n24 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[22] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[22]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[22]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[22]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[22]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[22]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[22]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[22]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[23]~FF  (.D(\u_buton/d4/n23 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[23] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[23]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[23]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[23]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[23]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[23]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[23]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[23]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[24]~FF  (.D(\u_buton/d4/n22 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[24] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[24]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[24]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[24]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[24]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[24]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[24]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[24]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[25]~FF  (.D(\u_buton/d4/n21 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[25] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[25]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[25]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[25]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[25]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[25]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[25]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[25]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[26]~FF  (.D(\u_buton/d4/n20 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[26] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[26]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[26]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[26]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[26]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[26]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[26]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[26]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[27]~FF  (.D(\u_buton/d4/n19 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[27] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[27]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[27]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[27]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[27]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[27]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[27]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[27]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[28]~FF  (.D(\u_buton/d4/n18 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[28] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[28]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[28]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[28]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[28]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[28]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[28]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[28]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[29]~FF  (.D(\u_buton/d4/n17 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[29] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[29]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[29]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[29]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[29]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[29]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[29]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[29]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[30]~FF  (.D(\u_buton/d4/n16 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[30] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[30]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[30]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[30]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[30]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[30]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[30]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[30]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d4/counter[31]~FF  (.D(\u_buton/d4/n15 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d4/n223 ), .Q(\u_buton/d4/counter[31] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d4/counter[31]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[31]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[31]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[31]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d4/counter[31]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d4/counter[31]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d4/counter[31]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[3]~FF  (.D(\u_buton/d5/n43 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[3]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[3]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[3]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[2]~FF  (.D(\u_buton/d5/n44 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[2]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[2]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[2]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/s2~FF  (.D(\u_buton/d5/s1 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d5/s2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d5/s2~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/s2~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/s2~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d5/s2~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/s2~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/s2~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/s2~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[0]~FF  (.D(\u_buton/d5/counter[0] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[0]~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d5/counter[0]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[0]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[1]~FF  (.D(\u_buton/d5/n45 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[1]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[1]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[1]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \buzzer~FF  (.D(\u_buton/d5/s2 ), .CE(\u_buton/d5/n222 ), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(buzzer)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \buzzer~FF .CLK_POLARITY = 1'b1;
    defparam \buzzer~FF .CE_POLARITY = 1'b1;
    defparam \buzzer~FF .SR_POLARITY = 1'b0;
    defparam \buzzer~FF .D_POLARITY = 1'b1;
    defparam \buzzer~FF .SR_SYNC = 1'b1;
    defparam \buzzer~FF .SR_VALUE = 1'b0;
    defparam \buzzer~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[4]~FF  (.D(\u_buton/d5/n42 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[4]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[4]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[4]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/s1~FF  (.D(btn_ek1_n), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d5/s1 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d5/s1~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/s1~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/s1~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d5/s1~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d5/s1~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/s1~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/s1~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[5]~FF  (.D(\u_buton/d5/n41 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[5]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[5]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[5]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[6]~FF  (.D(\u_buton/d5/n40 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[6]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[6]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[6]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[7]~FF  (.D(\u_buton/d5/n39 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[7]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[7]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[7]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[8]~FF  (.D(\u_buton/d5/n38 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[8]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[8]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[8]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[9]~FF  (.D(\u_buton/d5/n37 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[9]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[9]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[9]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[10]~FF  (.D(\u_buton/d5/n36 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[10]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[10]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[10]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[11]~FF  (.D(\u_buton/d5/n35 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[11]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[11]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[11]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[12]~FF  (.D(\u_buton/d5/n34 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[12]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[12]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[12]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[12]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[13]~FF  (.D(\u_buton/d5/n33 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[13]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[13]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[13]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[13]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[13]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[14]~FF  (.D(\u_buton/d5/n32 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[14]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[14]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[14]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[14]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[14]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[15]~FF  (.D(\u_buton/d5/n31 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[15]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[15]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[15]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[15]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[15]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[16]~FF  (.D(\u_buton/d5/n30 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[16]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[16]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[16]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[16]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[16]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[16]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[17]~FF  (.D(\u_buton/d5/n29 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[17] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[17]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[17]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[17]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[17]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[17]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[17]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[17]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[18]~FF  (.D(\u_buton/d5/n28 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[18] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[18]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[18]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[18]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[18]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[18]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[18]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[18]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[19]~FF  (.D(\u_buton/d5/n27 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[19] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[19]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[19]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[19]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[19]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[19]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[19]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[19]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[20]~FF  (.D(\u_buton/d5/n26 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[20] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[20]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[20]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[20]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[20]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[20]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[20]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[20]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[21]~FF  (.D(\u_buton/d5/n25 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[21] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[21]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[21]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[21]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[21]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[21]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[21]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[21]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[22]~FF  (.D(\u_buton/d5/n24 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[22] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[22]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[22]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[22]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[22]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[22]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[22]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[22]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[23]~FF  (.D(\u_buton/d5/n23 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[23] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[23]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[23]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[23]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[23]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[23]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[23]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[23]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[24]~FF  (.D(\u_buton/d5/n22 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[24] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[24]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[24]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[24]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[24]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[24]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[24]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[24]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[25]~FF  (.D(\u_buton/d5/n21 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[25] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[25]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[25]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[25]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[25]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[25]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[25]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[25]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[26]~FF  (.D(\u_buton/d5/n20 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[26] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[26]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[26]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[26]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[26]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[26]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[26]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[26]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[27]~FF  (.D(\u_buton/d5/n19 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[27] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[27]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[27]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[27]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[27]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[27]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[27]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[27]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[28]~FF  (.D(\u_buton/d5/n18 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[28] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[28]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[28]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[28]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[28]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[28]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[28]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[28]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[29]~FF  (.D(\u_buton/d5/n17 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[29] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[29]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[29]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[29]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[29]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[29]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[29]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[29]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[30]~FF  (.D(\u_buton/d5/n16 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[30] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[30]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[30]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[30]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[30]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[30]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[30]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[30]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d5/counter[31]~FF  (.D(\u_buton/d5/n15 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d5/n223 ), .Q(\u_buton/d5/counter[31] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d5/counter[31]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[31]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[31]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[31]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d5/counter[31]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d5/counter[31]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d5/counter[31]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[3]~FF  (.D(\u_buton/d6/n43 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[3]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[3]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[3]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[2]~FF  (.D(\u_buton/d6/n44 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[2]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[2]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[2]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/s2~FF  (.D(\u_buton/d6/s1 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d6/s2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d6/s2~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/s2~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/s2~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d6/s2~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/s2~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/s2~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/s2~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[0]~FF  (.D(\u_buton/d6/counter[0] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[0]~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d6/counter[0]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[0]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[1]~FF  (.D(\u_buton/d6/n45 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[1]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[1]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[1]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/kararli~FF  (.D(\u_buton/d6/s2 ), .CE(\u_buton/d6/n222 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_buton/d6/kararli )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/kararli~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/kararli~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/kararli~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d6/kararli~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/kararli~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/kararli~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/kararli~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[4]~FF  (.D(\u_buton/d6/n42 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[4]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[4]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[4]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/s1~FF  (.D(btn_ek2_n), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\u_buton/d6/s1 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(119)
    defparam \u_buton/d6/s1~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/s1~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/s1~FF .SR_POLARITY = 1'b0;
    defparam \u_buton/d6/s1~FF .D_POLARITY = 1'b0;
    defparam \u_buton/d6/s1~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/s1~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/s1~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[5]~FF  (.D(\u_buton/d6/n41 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[5]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[5]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[5]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[6]~FF  (.D(\u_buton/d6/n40 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[6]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[6]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[6]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[7]~FF  (.D(\u_buton/d6/n39 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[7]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[7]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[7]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[8]~FF  (.D(\u_buton/d6/n38 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[8]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[8]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[8]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[9]~FF  (.D(\u_buton/d6/n37 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[9]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[9]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[9]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[10]~FF  (.D(\u_buton/d6/n36 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[10]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[10]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[10]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[11]~FF  (.D(\u_buton/d6/n35 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[11]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[11]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[11]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[12]~FF  (.D(\u_buton/d6/n34 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[12]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[12]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[12]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[12]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[13]~FF  (.D(\u_buton/d6/n33 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[13]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[13]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[13]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[13]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[13]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[14]~FF  (.D(\u_buton/d6/n32 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[14]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[14]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[14]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[14]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[14]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[15]~FF  (.D(\u_buton/d6/n31 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[15]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[15]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[15]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[15]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[15]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[16]~FF  (.D(\u_buton/d6/n30 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[16]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[16]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[16]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[16]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[16]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[16]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[17]~FF  (.D(\u_buton/d6/n29 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[17] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[17]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[17]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[17]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[17]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[17]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[17]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[17]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[18]~FF  (.D(\u_buton/d6/n28 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[18] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[18]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[18]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[18]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[18]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[18]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[18]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[18]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[19]~FF  (.D(\u_buton/d6/n27 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[19] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[19]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[19]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[19]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[19]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[19]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[19]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[19]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[20]~FF  (.D(\u_buton/d6/n26 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[20] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[20]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[20]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[20]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[20]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[20]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[20]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[20]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[21]~FF  (.D(\u_buton/d6/n25 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[21] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[21]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[21]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[21]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[21]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[21]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[21]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[21]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[22]~FF  (.D(\u_buton/d6/n24 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[22] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[22]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[22]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[22]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[22]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[22]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[22]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[22]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[23]~FF  (.D(\u_buton/d6/n23 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[23] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[23]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[23]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[23]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[23]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[23]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[23]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[23]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[24]~FF  (.D(\u_buton/d6/n22 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[24] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[24]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[24]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[24]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[24]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[24]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[24]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[24]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[25]~FF  (.D(\u_buton/d6/n21 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[25] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[25]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[25]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[25]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[25]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[25]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[25]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[25]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[26]~FF  (.D(\u_buton/d6/n20 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[26] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[26]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[26]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[26]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[26]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[26]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[26]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[26]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[27]~FF  (.D(\u_buton/d6/n19 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[27] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[27]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[27]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[27]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[27]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[27]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[27]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[27]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[28]~FF  (.D(\u_buton/d6/n18 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[28] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[28]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[28]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[28]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[28]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[28]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[28]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[28]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[29]~FF  (.D(\u_buton/d6/n17 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[29] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[29]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[29]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[29]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[29]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[29]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[29]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[29]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[30]~FF  (.D(\u_buton/d6/n16 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[30] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[30]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[30]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[30]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[30]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[30]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[30]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[30]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_buton/d6/counter[31]~FF  (.D(\u_buton/d6/n15 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_buton/d6/n223 ), .Q(\u_buton/d6/counter[31] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(141)
    defparam \u_buton/d6/counter[31]~FF .CLK_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[31]~FF .CE_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[31]~FF .SR_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[31]~FF .D_POLARITY = 1'b1;
    defparam \u_buton/d6/counter[31]~FF .SR_SYNC = 1'b1;
    defparam \u_buton/d6/counter[31]~FF .SR_VALUE = 1'b0;
    defparam \u_buton/d6/counter[31]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \hiz_kademe[1]~FF  (.D(\kademe_carpan[7] ), .CE(\u_buton/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\hiz_kademe[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(68)
    defparam \hiz_kademe[1]~FF .CLK_POLARITY = 1'b1;
    defparam \hiz_kademe[1]~FF .CE_POLARITY = 1'b1;
    defparam \hiz_kademe[1]~FF .SR_POLARITY = 1'b0;
    defparam \hiz_kademe[1]~FF .D_POLARITY = 1'b1;
    defparam \hiz_kademe[1]~FF .SR_SYNC = 1'b1;
    defparam \hiz_kademe[1]~FF .SR_VALUE = 1'b0;
    defparam \hiz_kademe[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[0]~FF  (.D(\u_kumanda/n92 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/y_reg[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[0]~FF  (.D(\u_kumanda/bekci_sayac[0] ), 
           .CE(\u_kumanda/n178 ), .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), 
           .Q(\u_kumanda/bekci_sayac[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[0]~FF .D_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[0]~FF  (.D(\u_kumanda/hiz_y[0] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[0]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[0]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[0]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[0]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[0]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[0]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \baglanti_var~FF  (.D(\u_kumanda/cmd_valid ), .CE(ceg_net36), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(baglanti_var)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \baglanti_var~FF .CLK_POLARITY = 1'b1;
    defparam \baglanti_var~FF .CE_POLARITY = 1'b0;
    defparam \baglanti_var~FF .SR_POLARITY = 1'b0;
    defparam \baglanti_var~FF .D_POLARITY = 1'b1;
    defparam \baglanti_var~FF .SR_SYNC = 1'b1;
    defparam \baglanti_var~FF .SR_VALUE = 1'b0;
    defparam \baglanti_var~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[0]~FF  (.D(\u_kumanda/hiz_x[0] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[0]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[0]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[0]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[0]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[0]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[0]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[0]~FF  (.D(\u_kumanda/n79 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/x_reg[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/rx_valid~FF  (.D(\u_kumanda/u_uart_rx/sync[1] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/u_uart_rx/n504 ), .Q(\u_kumanda/rx_valid )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/rx_valid~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/rx_valid~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/rx_valid~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/rx_valid~FF .D_POLARITY = 1'b0;
    defparam \u_kumanda/rx_valid~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/rx_valid~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/rx_valid~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/state[0]~FF  (.D(\u_kumanda/u_uart_rx/state[0] ), 
           .CE(ceg_net98), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_uart_rx/state[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/state[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/state[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/state[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/state[0]~FF .D_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/state[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/state[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/state[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/rx_err~FF  (.D(\u_kumanda/u_uart_rx/sync[1] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/u_uart_rx/n504 ), .Q(\u_kumanda/rx_err )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/rx_err~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/rx_err~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/rx_err~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/rx_err~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/rx_err~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/rx_err~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/rx_err~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/cnt[0]~FF  (.D(\u_kumanda/u_uart_rx/n168 ), 
           .CE(ceg_net37), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_uart_rx/cnt[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/cnt[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/rx_data[0]~FF  (.D(\u_kumanda/u_uart_rx/shift[0] ), 
           .CE(\u_kumanda/u_uart_rx/n549 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/rx_data[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/rx_data[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/rx_data[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/rx_data[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/shift[0]~FF  (.D(\u_kumanda/u_uart_rx/shift[1] ), 
           .CE(\u_kumanda/u_uart_rx/n507 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_uart_rx/shift[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/shift[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/shift[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/bitn[0]~FF  (.D(\u_kumanda/u_uart_rx/n195 ), 
           .CE(ceg_net69), .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/u_uart_rx/bitn[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/bitn[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/bitn[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/sync[0]~FF  (.D(uart_rx), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\u_kumanda/u_uart_rx/sync[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(23)
    defparam \u_kumanda/u_uart_rx/sync[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/sync[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/sync[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/sync[0]~FF .D_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/sync[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/sync[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/sync[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/state[1]~FF  (.D(\u_kumanda/u_uart_rx/n170 ), 
           .CE(ceg_net98), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_uart_rx/state[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/state[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/state[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/state[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/state[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/state[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/state[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/state[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/cnt[1]~FF  (.D(\u_kumanda/u_uart_rx/n167 ), 
           .CE(ceg_net37), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_uart_rx/cnt[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/cnt[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/cnt[2]~FF  (.D(\u_kumanda/u_uart_rx/n166 ), 
           .CE(ceg_net37), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_uart_rx/cnt[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/cnt[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/cnt[3]~FF  (.D(\u_kumanda/u_uart_rx/n165 ), 
           .CE(ceg_net37), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_uart_rx/cnt[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/cnt[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/cnt[4]~FF  (.D(\u_kumanda/u_uart_rx/n164 ), 
           .CE(ceg_net37), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_uart_rx/cnt[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/cnt[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/cnt[5]~FF  (.D(\u_kumanda/u_uart_rx/n163 ), 
           .CE(ceg_net37), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_uart_rx/cnt[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/cnt[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/cnt[6]~FF  (.D(\u_kumanda/u_uart_rx/n162 ), 
           .CE(ceg_net37), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_uart_rx/cnt[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/cnt[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/cnt[7]~FF  (.D(\u_kumanda/u_uart_rx/n161 ), 
           .CE(ceg_net37), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_uart_rx/cnt[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/cnt[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[7]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/cnt[8]~FF  (.D(\u_kumanda/u_uart_rx/n160 ), 
           .CE(ceg_net37), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_uart_rx/cnt[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/cnt[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[8]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[8]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/cnt[8]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/cnt[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/rx_data[1]~FF  (.D(\u_kumanda/u_uart_rx/shift[1] ), 
           .CE(\u_kumanda/u_uart_rx/n549 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/rx_data[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/rx_data[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/rx_data[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/rx_data[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/rx_data[2]~FF  (.D(\u_kumanda/u_uart_rx/shift[2] ), 
           .CE(\u_kumanda/u_uart_rx/n549 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/rx_data[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/rx_data[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/rx_data[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/rx_data[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/rx_data[3]~FF  (.D(\u_kumanda/u_uart_rx/shift[3] ), 
           .CE(\u_kumanda/u_uart_rx/n549 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/rx_data[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/rx_data[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/rx_data[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/rx_data[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/rx_data[4]~FF  (.D(\u_kumanda/u_uart_rx/shift[4] ), 
           .CE(\u_kumanda/u_uart_rx/n549 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/rx_data[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/rx_data[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/rx_data[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/rx_data[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/rx_data[5]~FF  (.D(\u_kumanda/u_uart_rx/shift[5] ), 
           .CE(\u_kumanda/u_uart_rx/n549 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/rx_data[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/rx_data[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/rx_data[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/rx_data[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/rx_data[6]~FF  (.D(\u_kumanda/u_uart_rx/shift[6] ), 
           .CE(\u_kumanda/u_uart_rx/n549 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/rx_data[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/rx_data[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/rx_data[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/rx_data[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/rx_data[7]~FF  (.D(\u_kumanda/u_uart_rx/shift[7] ), 
           .CE(\u_kumanda/u_uart_rx/n549 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/rx_data[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/rx_data[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[7]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/rx_data[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/rx_data[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/rx_data[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/shift[1]~FF  (.D(\u_kumanda/u_uart_rx/shift[2] ), 
           .CE(\u_kumanda/u_uart_rx/n507 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_uart_rx/shift[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/shift[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/shift[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/shift[2]~FF  (.D(\u_kumanda/u_uart_rx/shift[3] ), 
           .CE(\u_kumanda/u_uart_rx/n507 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_uart_rx/shift[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/shift[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/shift[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/shift[3]~FF  (.D(\u_kumanda/u_uart_rx/shift[4] ), 
           .CE(\u_kumanda/u_uart_rx/n507 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_uart_rx/shift[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/shift[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/shift[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/shift[4]~FF  (.D(\u_kumanda/u_uart_rx/shift[5] ), 
           .CE(\u_kumanda/u_uart_rx/n507 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_uart_rx/shift[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/shift[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/shift[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/shift[5]~FF  (.D(\u_kumanda/u_uart_rx/shift[6] ), 
           .CE(\u_kumanda/u_uart_rx/n507 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_uart_rx/shift[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/shift[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/shift[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/shift[6]~FF  (.D(\u_kumanda/u_uart_rx/shift[7] ), 
           .CE(\u_kumanda/u_uart_rx/n507 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_uart_rx/shift[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/shift[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/shift[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/shift[7]~FF  (.D(\u_kumanda/u_uart_rx/sync[1] ), 
           .CE(\u_kumanda/u_uart_rx/n507 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_uart_rx/shift[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/shift[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[7]~FF .D_POLARITY = 1'b0;
    defparam \u_kumanda/u_uart_rx/shift[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/shift[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/shift[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/bitn[1]~FF  (.D(\u_kumanda/u_uart_rx/n194 ), 
           .CE(ceg_net69), .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/u_uart_rx/bitn[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/bitn[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/bitn[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/bitn[2]~FF  (.D(\u_kumanda/u_uart_rx/n193 ), 
           .CE(ceg_net69), .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/u_uart_rx/bitn[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(75)
    defparam \u_kumanda/u_uart_rx/bitn[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/bitn[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/bitn[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_uart_rx/sync[1]~FF  (.D(\u_kumanda/u_uart_rx/sync[0] ), 
           .CE(1'b1), .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/u_uart_rx/sync[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\uart_rx.v(23)
    defparam \u_kumanda/u_uart_rx/sync[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/sync[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/sync[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/sync[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_uart_rx/sync[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_uart_rx/sync[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_uart_rx/sync[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[0]~FF  (.D(\u_kumanda/u_cmd_parser/n254 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/ndig[0]~FF  (.D(\u_kumanda/u_cmd_parser/n258 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/ndig[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/ndig[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/ndig[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/ndig[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[0]~FF  (.D(\u_kumanda/u_cmd_parser/acc[0] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/in_y~FF  (.D(\u_kumanda/u_cmd_parser/n615 ), 
           .CE(ceg_net74), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/in_y )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/in_y~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/in_y~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/in_y~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/in_y~FF .D_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/in_y~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/in_y~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/in_y~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/bad~FF  (.D(\u_kumanda/u_cmd_parser/equal_23/n15 ), 
           .CE(ceg_net93), .CLK(\clk_50~O ), .SR(\u_kumanda/u_cmd_parser/n643 ), 
           .Q(\u_kumanda/u_cmd_parser/bad )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/bad~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/bad~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/bad~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/bad~FF .D_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/bad~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/bad~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/bad~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[0]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[0] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[0]~FF  (.D(\u_kumanda/u_cmd_parser/acc[0] ), .CE(\u_kumanda/u_cmd_parser/n646 ), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/cmd_y[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_valid~FF  (.D(\u_kumanda/u_cmd_parser/n100 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/u_cmd_parser/n650 ), .Q(\u_kumanda/cmd_valid )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_valid~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_valid~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_valid~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/cmd_valid~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_valid~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_valid~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_valid~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[1]~FF  (.D(\u_kumanda/u_cmd_parser/n253 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[2]~FF  (.D(\u_kumanda/u_cmd_parser/n252 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[3]~FF  (.D(\u_kumanda/u_cmd_parser/n251 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[4]~FF  (.D(\u_kumanda/u_cmd_parser/n250 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[5]~FF  (.D(\u_kumanda/u_cmd_parser/n249 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[6]~FF  (.D(\u_kumanda/u_cmd_parser/n248 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[7]~FF  (.D(\u_kumanda/u_cmd_parser/n247 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[7]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[8]~FF  (.D(\u_kumanda/u_cmd_parser/n246 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[8]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[8]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[8]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[9]~FF  (.D(\u_kumanda/u_cmd_parser/n245 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[9]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[9]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[9]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[9]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[10]~FF  (.D(\u_kumanda/u_cmd_parser/n244 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[10]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[10]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[10]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[10]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[11]~FF  (.D(\u_kumanda/u_cmd_parser/n243 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[11]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[11]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[11]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[11]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[12]~FF  (.D(\u_kumanda/u_cmd_parser/n242 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[12]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[12]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[12]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[12]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/acc[13]~FF  (.D(\u_kumanda/u_cmd_parser/n241 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/acc[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/acc[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[13]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[13]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[13]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[13]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/acc[13]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/acc[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/ndig[1]~FF  (.D(\u_kumanda/u_cmd_parser/n257 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/ndig[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/ndig[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/ndig[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/ndig[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/ndig[2]~FF  (.D(\u_kumanda/u_cmd_parser/n256 ), 
           .CE(ceg_net72), .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/u_cmd_parser/ndig[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/ndig[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/ndig[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/ndig[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/ndig[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[1]~FF  (.D(\u_kumanda/u_cmd_parser/acc[1] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[2]~FF  (.D(\u_kumanda/u_cmd_parser/acc[2] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[3]~FF  (.D(\u_kumanda/u_cmd_parser/acc[3] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[4]~FF  (.D(\u_kumanda/u_cmd_parser/acc[4] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[5]~FF  (.D(\u_kumanda/u_cmd_parser/acc[5] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[6]~FF  (.D(\u_kumanda/u_cmd_parser/acc[6] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[7]~FF  (.D(\u_kumanda/u_cmd_parser/acc[7] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[7]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[8]~FF  (.D(\u_kumanda/u_cmd_parser/acc[8] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[8]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[8]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[8]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[9]~FF  (.D(\u_kumanda/u_cmd_parser/acc[9] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[9]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[9]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[9]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[9]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[10]~FF  (.D(\u_kumanda/u_cmd_parser/acc[10] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[10]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[10]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[10]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[10]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/u_cmd_parser/x_tmp[11]~FF  (.D(\u_kumanda/u_cmd_parser/acc[11] ), 
           .CE(\u_kumanda/u_cmd_parser/n625 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/u_cmd_parser/x_tmp[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/u_cmd_parser/x_tmp[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[11]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[11]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[11]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/u_cmd_parser/x_tmp[11]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/u_cmd_parser/x_tmp[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[1]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[1] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[2]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[2] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[3]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[3] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[4]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[4] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[5]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[5] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[6]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[6] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[7]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[7] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[7]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[8]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[8] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[8]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[8]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[8]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[9]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[9] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[9]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[9]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[9]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[10]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[10] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[10]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[10]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[10]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_x[11]~FF  (.D(\u_kumanda/u_cmd_parser/x_tmp[11] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_x[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_x[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_x[11]~FF .D_POLARITY = 1'b0;
    defparam \u_kumanda/cmd_x[11]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_x[11]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_x[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[1]~FF  (.D(\u_kumanda/u_cmd_parser/acc[1] ), .CE(\u_kumanda/u_cmd_parser/n646 ), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/cmd_y[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[2]~FF  (.D(\u_kumanda/u_cmd_parser/acc[2] ), .CE(\u_kumanda/u_cmd_parser/n646 ), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/cmd_y[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[3]~FF  (.D(\u_kumanda/u_cmd_parser/acc[3] ), .CE(\u_kumanda/u_cmd_parser/n646 ), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/cmd_y[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[4]~FF  (.D(\u_kumanda/u_cmd_parser/acc[4] ), .CE(\u_kumanda/u_cmd_parser/n646 ), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/cmd_y[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[5]~FF  (.D(\u_kumanda/u_cmd_parser/acc[5] ), .CE(\u_kumanda/u_cmd_parser/n646 ), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/cmd_y[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[6]~FF  (.D(\u_kumanda/u_cmd_parser/acc[6] ), .CE(\u_kumanda/u_cmd_parser/n646 ), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/cmd_y[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[7]~FF  (.D(\u_kumanda/u_cmd_parser/acc[7] ), .CE(\u_kumanda/u_cmd_parser/n646 ), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/cmd_y[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[7]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[8]~FF  (.D(\u_kumanda/u_cmd_parser/acc[8] ), .CE(\u_kumanda/u_cmd_parser/n646 ), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/cmd_y[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[8]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[8]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[8]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[9]~FF  (.D(\u_kumanda/u_cmd_parser/acc[9] ), .CE(\u_kumanda/u_cmd_parser/n646 ), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/cmd_y[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[9]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[9]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[9]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[10]~FF  (.D(\u_kumanda/u_cmd_parser/acc[10] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_y[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[10]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[10]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[10]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/cmd_y[11]~FF  (.D(\u_kumanda/u_cmd_parser/acc[11] ), 
           .CE(\u_kumanda/u_cmd_parser/n646 ), .CLK(\clk_50~O ), .SR(1'b0), 
           .Q(\u_kumanda/cmd_y[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(67)
    defparam \u_kumanda/cmd_y[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/cmd_y[11]~FF .D_POLARITY = 1'b0;
    defparam \u_kumanda/cmd_y[11]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/cmd_y[11]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/cmd_y[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[1]~FF  (.D(\u_kumanda/n91 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/y_reg[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[2]~FF  (.D(\u_kumanda/n90 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/y_reg[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[3]~FF  (.D(\u_kumanda/n89 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/y_reg[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[4]~FF  (.D(\u_kumanda/n88 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/y_reg[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[5]~FF  (.D(\u_kumanda/n87 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/y_reg[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[6]~FF  (.D(\u_kumanda/n86 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/y_reg[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[7]~FF  (.D(\u_kumanda/n85 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[7]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/y_reg[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[8]~FF  (.D(\u_kumanda/n84 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[8]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[8]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[8]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/y_reg[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[9]~FF  (.D(\u_kumanda/n83 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[9]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[9]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[9]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[9]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[9]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/y_reg[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[10]~FF  (.D(\u_kumanda/n82 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[10]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[10]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[10]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[10]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[10]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/y_reg[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/y_reg[11]~FF  (.D(\u_kumanda/n81 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/y_reg[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b1, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/y_reg[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[11]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[11]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/y_reg[11]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/y_reg[11]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/y_reg[11]~FF .SR_VALUE = 1'b1;
    defparam \u_kumanda/y_reg[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[1]~FF  (.D(\u_kumanda/n211 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[2]~FF  (.D(\u_kumanda/n210 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[3]~FF  (.D(\u_kumanda/n209 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[4]~FF  (.D(\u_kumanda/n208 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[5]~FF  (.D(\u_kumanda/n207 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[6]~FF  (.D(\u_kumanda/n206 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[7]~FF  (.D(\u_kumanda/n205 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[7]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[8]~FF  (.D(\u_kumanda/n204 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[8]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[8]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[8]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[9]~FF  (.D(\u_kumanda/n203 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[9]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[9]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[9]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[9]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[10]~FF  (.D(\u_kumanda/n202 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[10]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[10]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[10]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[10]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[11]~FF  (.D(\u_kumanda/n201 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[11]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[11]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[11]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[11]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[12]~FF  (.D(\u_kumanda/n200 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[12]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[12]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[12]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[12]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[12]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[13]~FF  (.D(\u_kumanda/n199 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[13]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[13]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[13]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[13]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[13]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[14]~FF  (.D(\u_kumanda/n198 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[14]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[14]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[14]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[14]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[14]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[15]~FF  (.D(\u_kumanda/n197 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[15]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[15]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[15]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[15]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[15]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[16]~FF  (.D(\u_kumanda/n196 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[16]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[16]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[16]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[16]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[16]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[16]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[17]~FF  (.D(\u_kumanda/n195 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[17] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[17]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[17]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[17]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[17]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[17]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[17]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[17]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[18]~FF  (.D(\u_kumanda/n194 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[18] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[18]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[18]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[18]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[18]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[18]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[18]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[18]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[19]~FF  (.D(\u_kumanda/n193 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[19] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[19]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[19]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[19]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[19]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[19]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[19]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[19]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[20]~FF  (.D(\u_kumanda/n192 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[20] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[20]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[20]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[20]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[20]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[20]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[20]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[20]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[21]~FF  (.D(\u_kumanda/n191 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[21] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[21]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[21]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[21]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[21]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[21]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[21]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[21]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[22]~FF  (.D(\u_kumanda/n190 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[22] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[22]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[22]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[22]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[22]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[22]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[22]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[22]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/bekci_sayac[23]~FF  (.D(\u_kumanda/n189 ), .CE(\u_kumanda/n178 ), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n514 ), .Q(\u_kumanda/bekci_sayac[23] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(144)
    defparam \u_kumanda/bekci_sayac[23]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[23]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/bekci_sayac[23]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[23]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/bekci_sayac[23]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/bekci_sayac[23]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/bekci_sayac[23]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[1]~FF  (.D(\u_kumanda/u_map_x/n201 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[0]~FF  (.D(\u_kumanda/u_map_x/n202 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[2]~FF  (.D(\u_kumanda/u_map_x/n200 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[3]~FF  (.D(\u_kumanda/u_map_x/n199 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[4]~FF  (.D(\u_kumanda/u_map_x/n198 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[5]~FF  (.D(\u_kumanda/u_map_x/n197 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[6]~FF  (.D(\u_kumanda/u_map_x/n196 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[7]~FF  (.D(\u_kumanda/u_map_x/n195 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[7]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[8]~FF  (.D(\u_kumanda/u_map_x/n194 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[8]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[8]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[8]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[9]~FF  (.D(\u_kumanda/u_map_x/n193 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[9]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[9]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[9]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[10]~FF  (.D(\u_kumanda/u_map_x/n192 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[10]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[10]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[10]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[11]~FF  (.D(\u_kumanda/u_map_x/n191 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[11]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[11]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[11]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_x[12]~FF  (.D(\u_kumanda/u_map_x/n190 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_x[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_x[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[12]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[12]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_x[12]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_x[12]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_x[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[1]~FF  (.D(\u_kumanda/u_map_y/n201 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[0]~FF  (.D(\u_kumanda/u_map_y/n202 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[0]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[0]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[0]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[2]~FF  (.D(\u_kumanda/u_map_y/n200 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[3]~FF  (.D(\u_kumanda/u_map_y/n199 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[4]~FF  (.D(\u_kumanda/u_map_y/n198 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[5]~FF  (.D(\u_kumanda/u_map_y/n197 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[6]~FF  (.D(\u_kumanda/u_map_y/n196 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[7]~FF  (.D(\u_kumanda/u_map_y/n195 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[7]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[8]~FF  (.D(\u_kumanda/u_map_y/n194 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[8]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[8]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[8]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[9]~FF  (.D(\u_kumanda/u_map_y/n193 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[9]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[9]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[9]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[10]~FF  (.D(\u_kumanda/u_map_y/n192 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[10]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[10]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[10]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[11]~FF  (.D(\u_kumanda/u_map_y/n191 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[11]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[11]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[11]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/hiz_y[12]~FF  (.D(\u_kumanda/u_map_y/n190 ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(1'b0), .Q(\u_kumanda/hiz_y[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/hiz_y[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[12]~FF .SR_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[12]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/hiz_y[12]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/hiz_y[12]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/hiz_y[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[1]~FF  (.D(\u_kumanda/hiz_y[1] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[1]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[1]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[1]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[1]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[1]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[1]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[2]~FF  (.D(\u_kumanda/hiz_y[2] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[2]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[2]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[2]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[2]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[2]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[2]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[3]~FF  (.D(\u_kumanda/hiz_y[3] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[3]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[3]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[3]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[3]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[3]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[3]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[4]~FF  (.D(\u_kumanda/hiz_y[4] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[4]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[4]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[4]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[4]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[4]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[4]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[5]~FF  (.D(\u_kumanda/hiz_y[5] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[5]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[5]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[5]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[5]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[5]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[5]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[6]~FF  (.D(\u_kumanda/hiz_y[6] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[6]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[6]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[6]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[6]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[6]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[6]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[7]~FF  (.D(\u_kumanda/hiz_y[7] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[7]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[7]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[7]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[7]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[7]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[7]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[8]~FF  (.D(\u_kumanda/hiz_y[8] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[8]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[8]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[8]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[8]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[8]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[8]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[9]~FF  (.D(\u_kumanda/hiz_y[9] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[9]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[9]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[9]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[9]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[9]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[9]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[10]~FF  (.D(\u_kumanda/hiz_y[10] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[10]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[10]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[10]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[10]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[10]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[10]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[11]~FF  (.D(\u_kumanda/hiz_y[11] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[11]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[11]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[11]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[11]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[11]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[11]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_gaz[12]~FF  (.D(\u_kumanda/hiz_y[12] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_gaz[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_gaz[12]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_gaz[12]~FF .CE_POLARITY = 1'b1;
    defparam \bt_gaz[12]~FF .SR_POLARITY = 1'b1;
    defparam \bt_gaz[12]~FF .D_POLARITY = 1'b1;
    defparam \bt_gaz[12]~FF .SR_SYNC = 1'b1;
    defparam \bt_gaz[12]~FF .SR_VALUE = 1'b0;
    defparam \bt_gaz[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[1]~FF  (.D(\u_kumanda/hiz_x[1] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[1]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[1]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[1]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[1]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[1]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[1]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[2]~FF  (.D(\u_kumanda/hiz_x[2] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[2]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[2]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[2]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[2]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[2]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[2]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[3]~FF  (.D(\u_kumanda/hiz_x[3] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[3]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[3]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[3]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[3]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[3]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[3]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[4]~FF  (.D(\u_kumanda/hiz_x[4] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[4]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[4]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[4]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[4]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[4]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[4]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[5]~FF  (.D(\u_kumanda/hiz_x[5] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[5]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[5]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[5]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[5]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[5]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[5]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[6]~FF  (.D(\u_kumanda/hiz_x[6] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[6]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[6]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[6]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[6]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[6]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[6]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[7]~FF  (.D(\u_kumanda/hiz_x[7] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[7]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[7]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[7]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[7]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[7]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[7]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[8]~FF  (.D(\u_kumanda/hiz_x[8] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[8]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[8]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[8]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[8]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[8]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[8]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[9]~FF  (.D(\u_kumanda/hiz_x[9] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[9]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[9]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[9]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[9]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[9]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[9]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[10]~FF  (.D(\u_kumanda/hiz_x[10] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[10]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[10]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[10]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[10]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[10]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[10]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[11]~FF  (.D(\u_kumanda/hiz_x[11] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[11]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[11]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[11]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[11]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[11]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[11]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \bt_direksiyon[12]~FF  (.D(\u_kumanda/hiz_x[12] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\u_kumanda/n351 ), .Q(\bt_direksiyon[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(157)
    defparam \bt_direksiyon[12]~FF .CLK_POLARITY = 1'b1;
    defparam \bt_direksiyon[12]~FF .CE_POLARITY = 1'b1;
    defparam \bt_direksiyon[12]~FF .SR_POLARITY = 1'b1;
    defparam \bt_direksiyon[12]~FF .D_POLARITY = 1'b1;
    defparam \bt_direksiyon[12]~FF .SR_SYNC = 1'b1;
    defparam \bt_direksiyon[12]~FF .SR_VALUE = 1'b0;
    defparam \bt_direksiyon[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[1]~FF  (.D(\u_kumanda/n78 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[1]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[1]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[1]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/x_reg[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[2]~FF  (.D(\u_kumanda/n77 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[2]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[2]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[2]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/x_reg[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[3]~FF  (.D(\u_kumanda/n76 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[3]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[3]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[3]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/x_reg[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[4]~FF  (.D(\u_kumanda/n75 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[4]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[4]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[4]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/x_reg[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[5]~FF  (.D(\u_kumanda/n74 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[5]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[5]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[5]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/x_reg[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[6]~FF  (.D(\u_kumanda/n73 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[6]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[6]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[6]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/x_reg[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[7]~FF  (.D(\u_kumanda/n72 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[7]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[7]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[7]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/x_reg[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[8]~FF  (.D(\u_kumanda/n71 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[8]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[8]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[8]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/x_reg[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[9]~FF  (.D(\u_kumanda/n70 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[9]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[9]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[9]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[9]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[9]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/x_reg[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[10]~FF  (.D(\u_kumanda/n69 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[10]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[10]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[10]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[10]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[10]~FF .SR_VALUE = 1'b0;
    defparam \u_kumanda/x_reg[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_kumanda/x_reg[11]~FF  (.D(\u_kumanda/n68 ), .CE(ceg_net35), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_kumanda/x_reg[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b1, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(97)
    defparam \u_kumanda/x_reg[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[11]~FF .CE_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[11]~FF .SR_POLARITY = 1'b0;
    defparam \u_kumanda/x_reg[11]~FF .D_POLARITY = 1'b1;
    defparam \u_kumanda/x_reg[11]~FF .SR_SYNC = 1'b1;
    defparam \u_kumanda/x_reg[11]~FF .SR_VALUE = 1'b1;
    defparam \u_kumanda/x_reg[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \mod[0]~FF  (.D(buton_basili), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\mod[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \mod[0]~FF .CLK_POLARITY = 1'b1;
    defparam \mod[0]~FF .CE_POLARITY = 1'b1;
    defparam \mod[0]~FF .SR_POLARITY = 1'b0;
    defparam \mod[0]~FF .D_POLARITY = 1'b1;
    defparam \mod[0]~FF .SR_SYNC = 1'b1;
    defparam \mod[0]~FF .SR_VALUE = 1'b0;
    defparam \mod[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[3]~FF  (.D(\u_secici/sag_c[3] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sag_hiz[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[3]~FF .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[3]~FF .CE_POLARITY = 1'b1;
    defparam \sag_hiz[3]~FF .SR_POLARITY = 1'b0;
    defparam \sag_hiz[3]~FF .D_POLARITY = 1'b1;
    defparam \sag_hiz[3]~FF .SR_SYNC = 1'b1;
    defparam \sag_hiz[3]~FF .SR_VALUE = 1'b0;
    defparam \sag_hiz[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[4]~FF  (.D(\u_secici/sag_c[4] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sag_hiz[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[4]~FF .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[4]~FF .CE_POLARITY = 1'b1;
    defparam \sag_hiz[4]~FF .SR_POLARITY = 1'b0;
    defparam \sag_hiz[4]~FF .D_POLARITY = 1'b1;
    defparam \sag_hiz[4]~FF .SR_SYNC = 1'b1;
    defparam \sag_hiz[4]~FF .SR_VALUE = 1'b0;
    defparam \sag_hiz[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[5]~FF  (.D(\u_secici/sag_c[5] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sag_hiz[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[5]~FF .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[5]~FF .CE_POLARITY = 1'b1;
    defparam \sag_hiz[5]~FF .SR_POLARITY = 1'b0;
    defparam \sag_hiz[5]~FF .D_POLARITY = 1'b1;
    defparam \sag_hiz[5]~FF .SR_SYNC = 1'b1;
    defparam \sag_hiz[5]~FF .SR_VALUE = 1'b0;
    defparam \sag_hiz[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[6]~FF  (.D(\u_secici/sag_c[6] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sag_hiz[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[6]~FF .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[6]~FF .CE_POLARITY = 1'b1;
    defparam \sag_hiz[6]~FF .SR_POLARITY = 1'b0;
    defparam \sag_hiz[6]~FF .D_POLARITY = 1'b1;
    defparam \sag_hiz[6]~FF .SR_SYNC = 1'b1;
    defparam \sag_hiz[6]~FF .SR_VALUE = 1'b0;
    defparam \sag_hiz[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[7]~FF  (.D(\u_secici/sag_c[7] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sag_hiz[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[7]~FF .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[7]~FF .CE_POLARITY = 1'b1;
    defparam \sag_hiz[7]~FF .SR_POLARITY = 1'b0;
    defparam \sag_hiz[7]~FF .D_POLARITY = 1'b1;
    defparam \sag_hiz[7]~FF .SR_SYNC = 1'b1;
    defparam \sag_hiz[7]~FF .SR_VALUE = 1'b0;
    defparam \sag_hiz[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[8]~FF  (.D(\u_secici/sag_c[8] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sag_hiz[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[8]~FF .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[8]~FF .CE_POLARITY = 1'b1;
    defparam \sag_hiz[8]~FF .SR_POLARITY = 1'b0;
    defparam \sag_hiz[8]~FF .D_POLARITY = 1'b1;
    defparam \sag_hiz[8]~FF .SR_SYNC = 1'b1;
    defparam \sag_hiz[8]~FF .SR_VALUE = 1'b0;
    defparam \sag_hiz[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[9]~FF  (.D(\u_secici/sag_c[9] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sag_hiz[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[9]~FF .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[9]~FF .CE_POLARITY = 1'b1;
    defparam \sag_hiz[9]~FF .SR_POLARITY = 1'b0;
    defparam \sag_hiz[9]~FF .D_POLARITY = 1'b1;
    defparam \sag_hiz[9]~FF .SR_SYNC = 1'b1;
    defparam \sag_hiz[9]~FF .SR_VALUE = 1'b0;
    defparam \sag_hiz[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[10]~FF  (.D(\u_secici/sag_c[10] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sag_hiz[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[10]~FF .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[10]~FF .CE_POLARITY = 1'b1;
    defparam \sag_hiz[10]~FF .SR_POLARITY = 1'b0;
    defparam \sag_hiz[10]~FF .D_POLARITY = 1'b1;
    defparam \sag_hiz[10]~FF .SR_SYNC = 1'b1;
    defparam \sag_hiz[10]~FF .SR_VALUE = 1'b0;
    defparam \sag_hiz[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[11]~FF  (.D(\u_secici/sag_c[11] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sag_hiz[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[11]~FF .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[11]~FF .CE_POLARITY = 1'b1;
    defparam \sag_hiz[11]~FF .SR_POLARITY = 1'b0;
    defparam \sag_hiz[11]~FF .D_POLARITY = 1'b1;
    defparam \sag_hiz[11]~FF .SR_SYNC = 1'b1;
    defparam \sag_hiz[11]~FF .SR_VALUE = 1'b0;
    defparam \sag_hiz[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[12]~FF  (.D(\u_secici/u_mixer/sag_ham[13] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\sag_hiz[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[12]~FF .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[12]~FF .CE_POLARITY = 1'b1;
    defparam \sag_hiz[12]~FF .SR_POLARITY = 1'b0;
    defparam \sag_hiz[12]~FF .D_POLARITY = 1'b1;
    defparam \sag_hiz[12]~FF .SR_SYNC = 1'b1;
    defparam \sag_hiz[12]~FF .SR_VALUE = 1'b0;
    defparam \sag_hiz[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \mod[1]~FF  (.D(baglanti_var), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_secici/n290 ), .Q(\mod[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \mod[1]~FF .CLK_POLARITY = 1'b1;
    defparam \mod[1]~FF .CE_POLARITY = 1'b1;
    defparam \mod[1]~FF .SR_POLARITY = 1'b1;
    defparam \mod[1]~FF .D_POLARITY = 1'b1;
    defparam \mod[1]~FF .SR_SYNC = 1'b1;
    defparam \mod[1]~FF .SR_VALUE = 1'b0;
    defparam \mod[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[3]~FF  (.D(\u_secici/sol_c[3] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sol_hiz[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[3]~FF .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[3]~FF .CE_POLARITY = 1'b1;
    defparam \sol_hiz[3]~FF .SR_POLARITY = 1'b0;
    defparam \sol_hiz[3]~FF .D_POLARITY = 1'b1;
    defparam \sol_hiz[3]~FF .SR_SYNC = 1'b1;
    defparam \sol_hiz[3]~FF .SR_VALUE = 1'b0;
    defparam \sol_hiz[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[4]~FF  (.D(\u_secici/sol_c[4] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sol_hiz[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[4]~FF .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[4]~FF .CE_POLARITY = 1'b1;
    defparam \sol_hiz[4]~FF .SR_POLARITY = 1'b0;
    defparam \sol_hiz[4]~FF .D_POLARITY = 1'b1;
    defparam \sol_hiz[4]~FF .SR_SYNC = 1'b1;
    defparam \sol_hiz[4]~FF .SR_VALUE = 1'b0;
    defparam \sol_hiz[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[5]~FF  (.D(\u_secici/sol_c[5] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sol_hiz[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[5]~FF .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[5]~FF .CE_POLARITY = 1'b1;
    defparam \sol_hiz[5]~FF .SR_POLARITY = 1'b0;
    defparam \sol_hiz[5]~FF .D_POLARITY = 1'b1;
    defparam \sol_hiz[5]~FF .SR_SYNC = 1'b1;
    defparam \sol_hiz[5]~FF .SR_VALUE = 1'b0;
    defparam \sol_hiz[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[6]~FF  (.D(\u_secici/sol_c[6] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sol_hiz[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[6]~FF .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[6]~FF .CE_POLARITY = 1'b1;
    defparam \sol_hiz[6]~FF .SR_POLARITY = 1'b0;
    defparam \sol_hiz[6]~FF .D_POLARITY = 1'b1;
    defparam \sol_hiz[6]~FF .SR_SYNC = 1'b1;
    defparam \sol_hiz[6]~FF .SR_VALUE = 1'b0;
    defparam \sol_hiz[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[7]~FF  (.D(\u_secici/sol_c[7] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sol_hiz[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[7]~FF .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[7]~FF .CE_POLARITY = 1'b1;
    defparam \sol_hiz[7]~FF .SR_POLARITY = 1'b0;
    defparam \sol_hiz[7]~FF .D_POLARITY = 1'b1;
    defparam \sol_hiz[7]~FF .SR_SYNC = 1'b1;
    defparam \sol_hiz[7]~FF .SR_VALUE = 1'b0;
    defparam \sol_hiz[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[8]~FF  (.D(\u_secici/sol_c[8] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sol_hiz[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[8]~FF .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[8]~FF .CE_POLARITY = 1'b1;
    defparam \sol_hiz[8]~FF .SR_POLARITY = 1'b0;
    defparam \sol_hiz[8]~FF .D_POLARITY = 1'b1;
    defparam \sol_hiz[8]~FF .SR_SYNC = 1'b1;
    defparam \sol_hiz[8]~FF .SR_VALUE = 1'b0;
    defparam \sol_hiz[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[9]~FF  (.D(\u_secici/sol_c[9] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sol_hiz[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[9]~FF .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[9]~FF .CE_POLARITY = 1'b1;
    defparam \sol_hiz[9]~FF .SR_POLARITY = 1'b0;
    defparam \sol_hiz[9]~FF .D_POLARITY = 1'b1;
    defparam \sol_hiz[9]~FF .SR_SYNC = 1'b1;
    defparam \sol_hiz[9]~FF .SR_VALUE = 1'b0;
    defparam \sol_hiz[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[10]~FF  (.D(\u_secici/sol_c[10] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sol_hiz[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[10]~FF .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[10]~FF .CE_POLARITY = 1'b1;
    defparam \sol_hiz[10]~FF .SR_POLARITY = 1'b0;
    defparam \sol_hiz[10]~FF .D_POLARITY = 1'b1;
    defparam \sol_hiz[10]~FF .SR_SYNC = 1'b1;
    defparam \sol_hiz[10]~FF .SR_VALUE = 1'b0;
    defparam \sol_hiz[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[11]~FF  (.D(\u_secici/sol_c[11] ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sol_hiz[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[11]~FF .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[11]~FF .CE_POLARITY = 1'b1;
    defparam \sol_hiz[11]~FF .SR_POLARITY = 1'b0;
    defparam \sol_hiz[11]~FF .D_POLARITY = 1'b1;
    defparam \sol_hiz[11]~FF .SR_SYNC = 1'b1;
    defparam \sol_hiz[11]~FF .SR_VALUE = 1'b0;
    defparam \sol_hiz[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[12]~FF  (.D(\u_secici/u_mixer/sol_ham[13] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\sol_hiz[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[12]~FF .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[12]~FF .CE_POLARITY = 1'b1;
    defparam \sol_hiz[12]~FF .SR_POLARITY = 1'b0;
    defparam \sol_hiz[12]~FF .D_POLARITY = 1'b1;
    defparam \sol_hiz[12]~FF .SR_SYNC = 1'b1;
    defparam \sol_hiz[12]~FF .SR_VALUE = 1'b0;
    defparam \sol_hiz[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_GBUFCE CLKBUF__0 (.CE(1'b1), .I(clk_50), .O(\clk_50~O )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_GBUFCE, CE_POLARITY=1'b1 */ ;
    defparam CLKBUF__0.CE_POLARITY = 1'b1;
    EFX_ADD \AUX_ADD_CI__u_lamba/sub_62/add_2/i1  (.I0(1'b1), .I1(1'b1), 
            .CI(1'b0), .CO(n2503)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \AUX_ADD_CI__u_lamba/sub_62/add_2/i1 .I0_POLARITY = 1'b1;
    defparam \AUX_ADD_CI__u_lamba/sub_62/add_2/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \AUX_ADD_CI__u_secici/u_mixer/sub_4/add_2/i1  (.I0(1'b1), .I1(1'b1), 
            .CI(1'b0), .CO(n2502)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \AUX_ADD_CI__u_secici/u_mixer/sub_4/add_2/i1 .I0_POLARITY = 1'b1;
    defparam \AUX_ADD_CI__u_secici/u_mixer/sub_4/add_2/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \AUX_ADD_CI__u_kumanda/u_map_y/unary_minus_34/add_3/i1  (.I0(1'b1), 
            .I1(1'b1), .CI(1'b0), .CO(n2501)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \AUX_ADD_CI__u_kumanda/u_map_y/unary_minus_34/add_3/i1 .I0_POLARITY = 1'b1;
    defparam \AUX_ADD_CI__u_kumanda/u_map_y/unary_minus_34/add_3/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \AUX_ADD_CI__u_kumanda/u_map_x/unary_minus_34/add_3/i1  (.I0(1'b1), 
            .I1(1'b1), .CI(1'b0), .CO(n2500)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \AUX_ADD_CI__u_kumanda/u_map_x/unary_minus_34/add_3/i1 .I0_POLARITY = 1'b1;
    defparam \AUX_ADD_CI__u_kumanda/u_map_x/unary_minus_34/add_3/i1 .I1_POLARITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[0]~FF  (.D(\u_sol_motor/n219 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[0]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[0]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[0]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[0]~FF  (.D(\u_sol_motor/hedef_duty[0] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[0]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[0]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[0]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/yon[1]~FF  (.D(\u_sol_motor/n193 ), .CE(ceg_net80), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/yon[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/yon[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/yon[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/yon[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/yon[1]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/yon[1]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/yon[1]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/yon[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_rpwm~FF  (.D(\u_sol_motor/n222 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(sol_rpwm)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \sol_rpwm~FF .CLK_POLARITY = 1'b1;
    defparam \sol_rpwm~FF .CE_POLARITY = 1'b1;
    defparam \sol_rpwm~FF .SR_POLARITY = 1'b0;
    defparam \sol_rpwm~FF .D_POLARITY = 1'b1;
    defparam \sol_rpwm~FF .SR_SYNC = 1'b1;
    defparam \sol_rpwm~FF .SR_VALUE = 1'b0;
    defparam \sol_rpwm~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_lpwm~FF  (.D(\u_sol_motor/n225 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(sol_lpwm)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \sol_lpwm~FF .CLK_POLARITY = 1'b1;
    defparam \sol_lpwm~FF .CE_POLARITY = 1'b1;
    defparam \sol_lpwm~FF .SR_POLARITY = 1'b0;
    defparam \sol_lpwm~FF .D_POLARITY = 1'b1;
    defparam \sol_lpwm~FF .SR_SYNC = 1'b1;
    defparam \sol_lpwm~FF .SR_VALUE = 1'b0;
    defparam \sol_lpwm~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/yon[0]~FF  (.D(\u_sol_motor/n194 ), .CE(ceg_net80), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/yon[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/yon[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/yon[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/yon[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/yon[0]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/yon[0]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/yon[0]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/yon[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[1]~FF  (.D(\u_sol_motor/n218 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[1]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[1]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[1]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[2]~FF  (.D(\u_sol_motor/n217 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[2]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[2]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[2]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[3]~FF  (.D(\u_sol_motor/n216 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[3]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[3]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[3]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[4]~FF  (.D(\u_sol_motor/n215 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[4]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[4]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[4]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[5]~FF  (.D(\u_sol_motor/n214 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[5]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[5]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[5]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[6]~FF  (.D(\u_sol_motor/n213 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[6]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[6]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[6]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[7]~FF  (.D(\u_sol_motor/n212 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[7]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[7]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[7]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[8]~FF  (.D(\u_sol_motor/n211 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[8]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[8]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[8]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[9]~FF  (.D(\u_sol_motor/n210 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[9]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[9]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[9]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[9]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[9]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[10]~FF  (.D(\u_sol_motor/n209 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[10]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[10]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[10]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[10]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[10]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[11]~FF  (.D(\u_sol_motor/n208 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[11]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[11]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[11]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[11]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[11]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[12]~FF  (.D(\u_sol_motor/n207 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[12]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[12]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[12]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[12]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[12]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[13]~FF  (.D(\u_sol_motor/n206 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[13]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[13]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[13]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[13]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[13]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[14]~FF  (.D(\u_sol_motor/n205 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[14]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[14]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[14]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[14]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[14]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[15]~FF  (.D(\u_sol_motor/n204 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[15]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[15]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[15]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[15]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[15]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/bekle[16]~FF  (.D(\u_sol_motor/n203 ), .CE(ceg_net79), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/bekle[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/bekle[16]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[16]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[16]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/bekle[16]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/bekle[16]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/bekle[16]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/bekle[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[1]~FF  (.D(\u_sol_motor/hedef_duty[1] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[1]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[1]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[1]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[2]~FF  (.D(\u_sol_motor/hedef_duty[2] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[2]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[2]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[2]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[3]~FF  (.D(\u_sol_motor/hedef_duty[3] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[3]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[3]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[3]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[4]~FF  (.D(\u_sol_motor/hedef_duty[4] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[4]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[4]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[4]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[5]~FF  (.D(\u_sol_motor/hedef_duty[5] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[5]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[5]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[5]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[6]~FF  (.D(\u_sol_motor/hedef_duty[6] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[6]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[6]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[6]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[7]~FF  (.D(\u_sol_motor/hedef_duty[7] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[7]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[7]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[7]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[8]~FF  (.D(\u_sol_motor/hedef_duty[8] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[8]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[8]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[8]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[9]~FF  (.D(\u_sol_motor/hedef_duty[9] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[9]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[9]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[9]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[9]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[9]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[10]~FF  (.D(\u_sol_motor/hedef_duty[10] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[10]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[10]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[10]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[10]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[10]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sol_motor/duty[11]~FF  (.D(\u_sol_motor/hedef_duty[11] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sol_motor/duty[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sol_motor/duty[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[11]~FF .CE_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[11]~FF .SR_POLARITY = 1'b0;
    defparam \u_sol_motor/duty[11]~FF .D_POLARITY = 1'b1;
    defparam \u_sol_motor/duty[11]~FF .SR_SYNC = 1'b1;
    defparam \u_sol_motor/duty[11]~FF .SR_VALUE = 1'b0;
    defparam \u_sol_motor/duty[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[0]~FF  (.D(\u_sag_motor/n219 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[0]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[0]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[0]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[0]~FF  (.D(\u_sag_motor/hedef_duty[0] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[0]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[0]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[0]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/yon[1]~FF  (.D(\u_sag_motor/n193 ), .CE(ceg_net83), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/yon[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/yon[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/yon[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/yon[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/yon[1]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/yon[1]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/yon[1]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/yon[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_rpwm~FF  (.D(\u_sag_motor/n222 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(sag_rpwm)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \sag_rpwm~FF .CLK_POLARITY = 1'b1;
    defparam \sag_rpwm~FF .CE_POLARITY = 1'b1;
    defparam \sag_rpwm~FF .SR_POLARITY = 1'b0;
    defparam \sag_rpwm~FF .D_POLARITY = 1'b1;
    defparam \sag_rpwm~FF .SR_SYNC = 1'b1;
    defparam \sag_rpwm~FF .SR_VALUE = 1'b0;
    defparam \sag_rpwm~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_lpwm~FF  (.D(\u_sag_motor/n225 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(sag_lpwm)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \sag_lpwm~FF .CLK_POLARITY = 1'b1;
    defparam \sag_lpwm~FF .CE_POLARITY = 1'b1;
    defparam \sag_lpwm~FF .SR_POLARITY = 1'b0;
    defparam \sag_lpwm~FF .D_POLARITY = 1'b1;
    defparam \sag_lpwm~FF .SR_SYNC = 1'b1;
    defparam \sag_lpwm~FF .SR_VALUE = 1'b0;
    defparam \sag_lpwm~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/yon[0]~FF  (.D(\u_sag_motor/n194 ), .CE(ceg_net83), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/yon[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/yon[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/yon[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/yon[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/yon[0]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/yon[0]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/yon[0]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/yon[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[1]~FF  (.D(\u_sag_motor/n218 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[1]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[1]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[1]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[2]~FF  (.D(\u_sag_motor/n217 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[2]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[2]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[2]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[3]~FF  (.D(\u_sag_motor/n216 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[3]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[3]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[3]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[4]~FF  (.D(\u_sag_motor/n215 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[4]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[4]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[4]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[5]~FF  (.D(\u_sag_motor/n214 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[5]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[5]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[5]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[6]~FF  (.D(\u_sag_motor/n213 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[6]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[6]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[6]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[7]~FF  (.D(\u_sag_motor/n212 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[7]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[7]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[7]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[8]~FF  (.D(\u_sag_motor/n211 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[8]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[8]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[8]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[9]~FF  (.D(\u_sag_motor/n210 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[9]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[9]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[9]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[9]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[9]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[10]~FF  (.D(\u_sag_motor/n209 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[10]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[10]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[10]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[10]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[10]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[11]~FF  (.D(\u_sag_motor/n208 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[11]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[11]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[11]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[11]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[11]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[12]~FF  (.D(\u_sag_motor/n207 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[12]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[12]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[12]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[12]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[12]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[13]~FF  (.D(\u_sag_motor/n206 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[13]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[13]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[13]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[13]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[13]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[14]~FF  (.D(\u_sag_motor/n205 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[14]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[14]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[14]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[14]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[14]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[15]~FF  (.D(\u_sag_motor/n204 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[15]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[15]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[15]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[15]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[15]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/bekle[16]~FF  (.D(\u_sag_motor/n203 ), .CE(ceg_net82), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/bekle[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/bekle[16]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[16]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[16]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/bekle[16]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/bekle[16]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/bekle[16]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/bekle[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[1]~FF  (.D(\u_sag_motor/hedef_duty[1] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[1]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[1]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[1]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[2]~FF  (.D(\u_sag_motor/hedef_duty[2] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[2]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[2]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[2]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[3]~FF  (.D(\u_sag_motor/hedef_duty[3] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[3]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[3]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[3]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[4]~FF  (.D(\u_sag_motor/hedef_duty[4] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[4]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[4]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[4]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[5]~FF  (.D(\u_sag_motor/hedef_duty[5] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[5]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[5]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[5]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[6]~FF  (.D(\u_sag_motor/hedef_duty[6] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[6]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[6]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[6]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[7]~FF  (.D(\u_sag_motor/hedef_duty[7] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[7]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[7]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[7]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[8]~FF  (.D(\u_sag_motor/hedef_duty[8] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[8]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[8]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[8]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[9]~FF  (.D(\u_sag_motor/hedef_duty[9] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[9]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[9]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[9]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[9]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[9]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[10]~FF  (.D(\u_sag_motor/hedef_duty[10] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[10]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[10]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[10]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[10]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[10]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_sag_motor/duty[11]~FF  (.D(\u_sag_motor/hedef_duty[11] ), .CE(\u_sol_motor/equal_13/n23 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_sag_motor/duty[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(68)
    defparam \u_sag_motor/duty[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[11]~FF .CE_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[11]~FF .SR_POLARITY = 1'b0;
    defparam \u_sag_motor/duty[11]~FF .D_POLARITY = 1'b1;
    defparam \u_sag_motor/duty[11]~FF .SR_SYNC = 1'b1;
    defparam \u_sag_motor/duty[11]~FF .SR_VALUE = 1'b0;
    defparam \u_sag_motor/duty[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_1hz[0]~FF  (.D(\u_lamba/s_1hz[0] ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_1hz[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_1hz[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[0]~FF .D_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[0]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_1hz[0]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_1hz[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_4hz[0]~FF  (.D(\u_lamba/n154 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_4hz[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_4hz[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[0]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[0]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_4hz[0]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_4hz[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/y_1hz~FF  (.D(\u_lamba/y_1hz ), .CE(\u_lamba/n679 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/y_1hz )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/y_1hz~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/y_1hz~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/y_1hz~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/y_1hz~FF .D_POLARITY = 1'b0;
    defparam \u_lamba/y_1hz~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/y_1hz~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/y_1hz~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_15hz[0]~FF  (.D(\u_lamba/n178 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_15hz[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_15hz[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[0]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[0]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[0]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_15hz[0]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_15hz[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/y_4hz~FF  (.D(\u_lamba/y_4hz ), .CE(\u_lamba/n680 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/y_4hz )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/y_4hz~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/y_4hz~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/y_4hz~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/y_4hz~FF .D_POLARITY = 1'b0;
    defparam \u_lamba/y_4hz~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/y_4hz~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/y_4hz~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[0]~FF  (.D(\u_lamba/toplam[0] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[0]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[0]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[0]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[0]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/y_15hz~FF  (.D(\u_lamba/y_15hz ), .CE(\u_lamba/n681 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/y_15hz )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/y_15hz~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/y_15hz~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/y_15hz~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/y_15hz~FF .D_POLARITY = 1'b0;
    defparam \u_lamba/y_15hz~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/y_15hz~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/y_15hz~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[0]~FF  (.D(\u_lamba/fren_kalan_ms[0] ), 
           .CE(\u_lamba/n413 ), .CLK(\clk_50~O ), .SR(\u_lamba/n836 ), 
           .Q(\u_lamba/fren_kalan_ms[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[0]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[0]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[0]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[0]~FF .D_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[0]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[0]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \led[0]~FF  (.D(\u_lamba/y_1hz ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(led[0])) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(139)
    defparam \led[0]~FF .CLK_POLARITY = 1'b1;
    defparam \led[0]~FF .CE_POLARITY = 1'b1;
    defparam \led[0]~FF .SR_POLARITY = 1'b0;
    defparam \led[0]~FF .D_POLARITY = 1'b1;
    defparam \led[0]~FF .SR_SYNC = 1'b1;
    defparam \led[0]~FF .SR_VALUE = 1'b0;
    defparam \led[0]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \lamba_sol_sinyal~FF  (.D(\u_lamba/n541 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(lamba_sol_sinyal)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(139)
    defparam \lamba_sol_sinyal~FF .CLK_POLARITY = 1'b1;
    defparam \lamba_sol_sinyal~FF .CE_POLARITY = 1'b1;
    defparam \lamba_sol_sinyal~FF .SR_POLARITY = 1'b0;
    defparam \lamba_sol_sinyal~FF .D_POLARITY = 1'b1;
    defparam \lamba_sol_sinyal~FF .SR_SYNC = 1'b1;
    defparam \lamba_sol_sinyal~FF .SR_VALUE = 1'b0;
    defparam \lamba_sol_sinyal~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \lamba_sag_sinyal~FF  (.D(\u_lamba/n544 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(lamba_sag_sinyal)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(139)
    defparam \lamba_sag_sinyal~FF .CLK_POLARITY = 1'b1;
    defparam \lamba_sag_sinyal~FF .CE_POLARITY = 1'b1;
    defparam \lamba_sag_sinyal~FF .SR_POLARITY = 1'b0;
    defparam \lamba_sag_sinyal~FF .D_POLARITY = 1'b1;
    defparam \lamba_sag_sinyal~FF .SR_SYNC = 1'b1;
    defparam \lamba_sag_sinyal~FF .SR_VALUE = 1'b0;
    defparam \lamba_sag_sinyal~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \lamba_fren~FF  (.D(\u_lamba/n546 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(lamba_fren)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(139)
    defparam \lamba_fren~FF .CLK_POLARITY = 1'b1;
    defparam \lamba_fren~FF .CE_POLARITY = 1'b1;
    defparam \lamba_fren~FF .SR_POLARITY = 1'b0;
    defparam \lamba_fren~FF .D_POLARITY = 1'b1;
    defparam \lamba_fren~FF .SR_SYNC = 1'b1;
    defparam \lamba_fren~FF .SR_VALUE = 1'b0;
    defparam \lamba_fren~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \lamba_geri~FF  (.D(\u_lamba/geri ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(lamba_geri)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(139)
    defparam \lamba_geri~FF .CLK_POLARITY = 1'b1;
    defparam \lamba_geri~FF .CE_POLARITY = 1'b1;
    defparam \lamba_geri~FF .SR_POLARITY = 1'b0;
    defparam \lamba_geri~FF .D_POLARITY = 1'b1;
    defparam \lamba_geri~FF .SR_SYNC = 1'b1;
    defparam \lamba_geri~FF .SR_VALUE = 1'b0;
    defparam \lamba_geri~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \lamba_far~FF  (.D(\u_lamba/equal_73/n3 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(lamba_far)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(139)
    defparam \lamba_far~FF .CLK_POLARITY = 1'b1;
    defparam \lamba_far~FF .CE_POLARITY = 1'b1;
    defparam \lamba_far~FF .SR_POLARITY = 1'b0;
    defparam \lamba_far~FF .D_POLARITY = 1'b1;
    defparam \lamba_far~FF .SR_SYNC = 1'b1;
    defparam \lamba_far~FF .SR_VALUE = 1'b0;
    defparam \lamba_far~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_1hz[1]~FF  (.D(\u_lamba/n129 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_1hz[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_1hz[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[1]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[1]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_1hz[1]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_1hz[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_1hz[2]~FF  (.D(\u_lamba/n128 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_1hz[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_1hz[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[2]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[2]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_1hz[2]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_1hz[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_1hz[3]~FF  (.D(\u_lamba/n117 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_1hz[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_1hz[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[3]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[3]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_1hz[3]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_1hz[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_1hz[4]~FF  (.D(\u_lamba/n126 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_1hz[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_1hz[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[4]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[4]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_1hz[4]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_1hz[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_1hz[5]~FF  (.D(\u_lamba/n125 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_1hz[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_1hz[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[5]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[5]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_1hz[5]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_1hz[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_1hz[6]~FF  (.D(\u_lamba/n124 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_1hz[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_1hz[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[6]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[6]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_1hz[6]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_1hz[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_1hz[7]~FF  (.D(\u_lamba/n123 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_1hz[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_1hz[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[7]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[7]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_1hz[7]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_1hz[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_1hz[8]~FF  (.D(\u_lamba/n122 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_1hz[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_1hz[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_1hz[8]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_1hz[8]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_1hz[8]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_1hz[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_4hz[1]~FF  (.D(\u_lamba/n153 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_4hz[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_4hz[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[1]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[1]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_4hz[1]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_4hz[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_4hz[2]~FF  (.D(\u_lamba/n152 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_4hz[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_4hz[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[2]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[2]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_4hz[2]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_4hz[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_4hz[3]~FF  (.D(\u_lamba/n151 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_4hz[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_4hz[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[3]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[3]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_4hz[3]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_4hz[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_4hz[4]~FF  (.D(\u_lamba/n150 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_4hz[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_4hz[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[4]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[4]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_4hz[4]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_4hz[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_4hz[5]~FF  (.D(\u_lamba/n149 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_4hz[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_4hz[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[5]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[5]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_4hz[5]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_4hz[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_4hz[6]~FF  (.D(\u_lamba/n148 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_4hz[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_4hz[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[6]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[6]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_4hz[6]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_4hz[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_4hz[7]~FF  (.D(\u_lamba/n137 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_4hz[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_4hz[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[7]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[7]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_4hz[7]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_4hz[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_4hz[8]~FF  (.D(\u_lamba/n136 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_4hz[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_4hz[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_4hz[8]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_4hz[8]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_4hz[8]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_4hz[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_15hz[1]~FF  (.D(\u_lamba/n177 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_15hz[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_15hz[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[1]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[1]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[1]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_15hz[1]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_15hz[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_15hz[2]~FF  (.D(\u_lamba/n176 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_15hz[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_15hz[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[2]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[2]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_15hz[2]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_15hz[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_15hz[3]~FF  (.D(\u_lamba/n175 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_15hz[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_15hz[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[3]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[3]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[3]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_15hz[3]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_15hz[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_15hz[4]~FF  (.D(\u_lamba/n164 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_15hz[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_15hz[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[4]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[4]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_15hz[4]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_15hz[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_15hz[5]~FF  (.D(\u_lamba/n163 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_15hz[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_15hz[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[5]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[5]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_15hz[5]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_15hz[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_15hz[6]~FF  (.D(\u_lamba/n172 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_15hz[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_15hz[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[6]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[6]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_15hz[6]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_15hz[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_15hz[7]~FF  (.D(\u_lamba/n161 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_15hz[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_15hz[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[7]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[7]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_15hz[7]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_15hz[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/s_15hz[8]~FF  (.D(\u_lamba/n170 ), .CE(\u_lamba/equal_3/n63 ), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/s_15hz[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(81)
    defparam \u_lamba/s_15hz[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/s_15hz[8]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/s_15hz[8]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/s_15hz[8]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/s_15hz[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[1]~FF  (.D(\u_lamba/buyukluk[1] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[1]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[1]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[1]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[1]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[2]~FF  (.D(\u_lamba/buyukluk[2] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[2]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[2]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[2]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[3]~FF  (.D(\u_lamba/buyukluk[3] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[3]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[3]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[3]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[3]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[4]~FF  (.D(\u_lamba/buyukluk[4] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[4]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[4]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[4]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[5]~FF  (.D(\u_lamba/buyukluk[5] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[5]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[5]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[5]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[6]~FF  (.D(\u_lamba/buyukluk[6] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[6]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[6]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[6]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[7]~FF  (.D(\u_lamba/buyukluk[7] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[7]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[7]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[7]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[8]~FF  (.D(\u_lamba/buyukluk[8] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[8]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[8]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[8]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[9]~FF  (.D(\u_lamba/buyukluk[9] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[9]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[9]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[9]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[9]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[10]~FF  (.D(\u_lamba/buyukluk[10] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[10]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[10]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[10]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[10]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[11]~FF  (.D(\u_lamba/buyukluk[11] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[11]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[11]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[11]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[11]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[12]~FF  (.D(\u_lamba/buyukluk[12] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[12]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[12]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[12]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[12]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[13]~FF  (.D(\u_lamba/buyukluk[13] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[13]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[13]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[13]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[13]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[13]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[14]~FF  (.D(\u_lamba/buyukluk[14] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[14]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[14]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[14]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[14]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[14]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[15]~FF  (.D(\u_lamba/buyukluk[15] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[15]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[15]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[15]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[15]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[15]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/onceki_buyukluk[16]~FF  (.D(\u_lamba/buyukluk[16] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/onceki_buyukluk[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/onceki_buyukluk[16]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[16]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[16]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/onceki_buyukluk[16]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/onceki_buyukluk[16]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/onceki_buyukluk[16]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/onceki_buyukluk[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[1]~FF  (.D(\u_lamba/n429 ), .CE(\u_lamba/n413 ), 
           .CLK(\clk_50~O ), .SR(\u_lamba/n836 ), .Q(\u_lamba/fren_kalan_ms[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[1]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[1]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[1]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[1]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[1]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[1]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[2]~FF  (.D(\u_lamba/n462 ), .CE(ceg_net52), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/fren_kalan_ms[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[2]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[2]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[2]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[2]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[2]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[3]~FF  (.D(\u_lamba/n427 ), .CE(\u_lamba/n413 ), 
           .CLK(\clk_50~O ), .SR(\u_lamba/n836 ), .Q(\u_lamba/fren_kalan_ms[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[3]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[3]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[3]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[4]~FF  (.D(\u_lamba/n460 ), .CE(ceg_net52), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/fren_kalan_ms[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[4]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[4]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[4]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[4]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[4]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[5]~FF  (.D(\u_lamba/n459 ), .CE(ceg_net52), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/fren_kalan_ms[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[5]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[5]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[5]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[5]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[5]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[6]~FF  (.D(\u_lamba/n458 ), .CE(ceg_net52), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/fren_kalan_ms[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[6]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[6]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[6]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[6]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[6]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[7]~FF  (.D(\u_lamba/n457 ), .CE(ceg_net52), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/fren_kalan_ms[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[7]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[7]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[7]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[7]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[7]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[8]~FF  (.D(\u_lamba/n456 ), .CE(ceg_net52), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\u_lamba/fren_kalan_ms[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[8]~FF .CE_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[8]~FF .SR_POLARITY = 1'b0;
    defparam \u_lamba/fren_kalan_ms[8]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[8]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[8]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[9]~FF  (.D(\u_lamba/n421 ), .CE(\u_lamba/n413 ), 
           .CLK(\clk_50~O ), .SR(\u_lamba/n836 ), .Q(\u_lamba/fren_kalan_ms[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[9]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[9]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[9]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[10]~FF  (.D(\u_lamba/n420 ), .CE(\u_lamba/n413 ), 
           .CLK(\clk_50~O ), .SR(\u_lamba/n836 ), .Q(\u_lamba/fren_kalan_ms[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[10]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[10]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[10]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[11]~FF  (.D(\u_lamba/n419 ), .CE(\u_lamba/n413 ), 
           .CLK(\clk_50~O ), .SR(\u_lamba/n836 ), .Q(\u_lamba/fren_kalan_ms[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[11]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[11]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[11]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[12]~FF  (.D(\u_lamba/n418 ), .CE(\u_lamba/n413 ), 
           .CLK(\clk_50~O ), .SR(\u_lamba/n836 ), .Q(\u_lamba/fren_kalan_ms[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[12]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[12]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[12]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[12]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[13]~FF  (.D(\u_lamba/n417 ), .CE(\u_lamba/n413 ), 
           .CLK(\clk_50~O ), .SR(\u_lamba/n836 ), .Q(\u_lamba/fren_kalan_ms[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[13]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[13]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[13]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[13]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[13]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[14]~FF  (.D(\u_lamba/n416 ), .CE(\u_lamba/n413 ), 
           .CLK(\clk_50~O ), .SR(\u_lamba/n836 ), .Q(\u_lamba/fren_kalan_ms[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[14]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[14]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[14]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[14]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[14]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/fren_kalan_ms[15]~FF  (.D(\u_lamba/n415 ), .CE(\u_lamba/n413 ), 
           .CLK(\clk_50~O ), .SR(\u_lamba/n836 ), .Q(\u_lamba/fren_kalan_ms[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(115)
    defparam \u_lamba/fren_kalan_ms[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[15]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[15]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[15]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/fren_kalan_ms[15]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/fren_kalan_ms[15]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/fren_kalan_ms[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \led[1]~FF  (.D(\u_lamba/n536 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(led[1])) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(139)
    defparam \led[1]~FF .CLK_POLARITY = 1'b1;
    defparam \led[1]~FF .CE_POLARITY = 1'b1;
    defparam \led[1]~FF .SR_POLARITY = 1'b0;
    defparam \led[1]~FF .D_POLARITY = 1'b1;
    defparam \led[1]~FF .SR_SYNC = 1'b1;
    defparam \led[1]~FF .SR_VALUE = 1'b0;
    defparam \led[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \led[2]~FF  (.D(\mod[1] ), .CE(1'b1), .CLK(\clk_50~O ), .SR(\por_say[20] ), 
           .Q(led[2])) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(139)
    defparam \led[2]~FF .CLK_POLARITY = 1'b1;
    defparam \led[2]~FF .CE_POLARITY = 1'b1;
    defparam \led[2]~FF .SR_POLARITY = 1'b0;
    defparam \led[2]~FF .D_POLARITY = 1'b1;
    defparam \led[2]~FF .SR_SYNC = 1'b1;
    defparam \led[2]~FF .SR_VALUE = 1'b0;
    defparam \led[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \led[3]~FF  (.D(\u_lamba/duruyor ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(led[3])) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(139)
    defparam \led[3]~FF .CLK_POLARITY = 1'b1;
    defparam \led[3]~FF .CE_POLARITY = 1'b1;
    defparam \led[3]~FF .SR_POLARITY = 1'b0;
    defparam \led[3]~FF .D_POLARITY = 1'b0;
    defparam \led[3]~FF .SR_SYNC = 1'b1;
    defparam \led[3]~FF .SR_VALUE = 1'b0;
    defparam \led[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[2]~FF  (.D(\u_lamba/n38 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[2]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[2]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[2]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[2]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[2]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[2]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[3]~FF  (.D(\u_lamba/n37 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[3]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[3]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[3]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[3]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[3]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[3]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[4]~FF  (.D(\u_lamba/n36 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[4]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[4]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[4]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[4]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[4]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[4]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[5]~FF  (.D(\u_lamba/n35 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[5]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[5]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[5]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[5]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[5]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[5]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[6]~FF  (.D(\u_lamba/n34 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[6]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[6]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[6]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[6]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[6]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[6]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[7]~FF  (.D(\u_lamba/n33 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[7]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[7]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[7]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[7]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[7]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[7]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[8]~FF  (.D(\u_lamba/n32 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[8]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[8]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[8]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[8]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[8]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[8]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[9]~FF  (.D(\u_lamba/n31 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[9]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[9]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[9]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[9]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[9]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[9]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[10]~FF  (.D(\u_lamba/n30 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[10]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[10]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[10]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[10]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[10]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[10]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[11]~FF  (.D(\u_lamba/n29 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[11]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[11]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[11]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[11]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[11]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[11]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[12]~FF  (.D(\u_lamba/n28 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[12]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[12]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[12]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[12]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[12]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[12]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[13]~FF  (.D(\u_lamba/n27 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[13]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[13]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[13]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[13]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[13]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[13]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[14]~FF  (.D(\u_lamba/n26 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[14]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[14]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[14]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[14]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[14]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[14]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[15]~FF  (.D(\u_lamba/n25 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[15]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[15]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[15]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[15]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[15]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[15]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[16]~FF  (.D(\u_lamba/n24 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[16]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[16]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[16]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[16]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[16]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[16]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[17]~FF  (.D(\u_lamba/n23 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[17] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[17]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[17]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[17]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[17]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[17]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[17]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[17]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[18]~FF  (.D(\u_lamba/n22 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[18] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[18]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[18]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[18]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[18]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[18]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[18]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[18]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[19]~FF  (.D(\u_lamba/n21 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[19] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[19]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[19]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[19]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[19]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[19]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[19]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[19]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[20]~FF  (.D(\u_lamba/n20 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[20] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[20]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[20]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[20]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[20]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[20]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[20]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[20]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[21]~FF  (.D(\u_lamba/n19 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[21] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[21]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[21]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[21]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[21]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[21]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[21]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[21]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[22]~FF  (.D(\u_lamba/n18 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[22] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[22]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[22]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[22]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[22]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[22]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[22]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[22]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[23]~FF  (.D(\u_lamba/n17 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[23] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[23]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[23]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[23]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[23]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[23]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[23]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[23]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[24]~FF  (.D(\u_lamba/n16 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[24] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[24]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[24]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[24]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[24]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[24]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[24]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[24]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[25]~FF  (.D(\u_lamba/n15 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[25] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[25]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[25]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[25]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[25]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[25]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[25]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[25]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[26]~FF  (.D(\u_lamba/n14 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[26] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[26]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[26]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[26]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[26]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[26]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[26]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[26]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[27]~FF  (.D(\u_lamba/n13 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[27] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[27]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[27]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[27]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[27]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[27]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[27]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[27]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[28]~FF  (.D(\u_lamba/n12 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[28] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[28]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[28]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[28]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[28]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[28]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[28]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[28]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[29]~FF  (.D(\u_lamba/n11 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[29] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[29]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[29]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[29]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[29]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[29]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[29]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[29]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[30]~FF  (.D(\u_lamba/n10 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[30] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[30]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[30]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[30]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[30]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[30]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[30]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[30]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \u_lamba/tik_sayac[31]~FF  (.D(\u_lamba/n9 ), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\u_lamba/n6 ), .Q(\u_lamba/tik_sayac[31] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(58)
    defparam \u_lamba/tik_sayac[31]~FF .CLK_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[31]~FF .CE_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[31]~FF .SR_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[31]~FF .D_POLARITY = 1'b1;
    defparam \u_lamba/tik_sayac[31]~FF .SR_SYNC = 1'b1;
    defparam \u_lamba/tik_sayac[31]~FF .SR_VALUE = 1'b0;
    defparam \u_lamba/tik_sayac[31]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[1]~FF  (.D(n28), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[1]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[1]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[1]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[1]~FF .D_POLARITY = 1'b1;
    defparam \por_say[1]~FF .SR_SYNC = 1'b1;
    defparam \por_say[1]~FF .SR_VALUE = 1'b0;
    defparam \por_say[1]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[2]~FF  (.D(n27), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[2]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[2]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[2]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[2]~FF .D_POLARITY = 1'b1;
    defparam \por_say[2]~FF .SR_SYNC = 1'b1;
    defparam \por_say[2]~FF .SR_VALUE = 1'b0;
    defparam \por_say[2]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[3]~FF  (.D(n26), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[3]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[3]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[3]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[3]~FF .D_POLARITY = 1'b1;
    defparam \por_say[3]~FF .SR_SYNC = 1'b1;
    defparam \por_say[3]~FF .SR_VALUE = 1'b0;
    defparam \por_say[3]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[4]~FF  (.D(n25), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[4]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[4]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[4]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[4]~FF .D_POLARITY = 1'b1;
    defparam \por_say[4]~FF .SR_SYNC = 1'b1;
    defparam \por_say[4]~FF .SR_VALUE = 1'b0;
    defparam \por_say[4]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[5]~FF  (.D(n24), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[5]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[5]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[5]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[5]~FF .D_POLARITY = 1'b1;
    defparam \por_say[5]~FF .SR_SYNC = 1'b1;
    defparam \por_say[5]~FF .SR_VALUE = 1'b0;
    defparam \por_say[5]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[6]~FF  (.D(n23), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[6]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[6]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[6]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[6]~FF .D_POLARITY = 1'b1;
    defparam \por_say[6]~FF .SR_SYNC = 1'b1;
    defparam \por_say[6]~FF .SR_VALUE = 1'b0;
    defparam \por_say[6]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[7]~FF  (.D(n22), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[7]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[7]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[7]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[7]~FF .D_POLARITY = 1'b1;
    defparam \por_say[7]~FF .SR_SYNC = 1'b1;
    defparam \por_say[7]~FF .SR_VALUE = 1'b0;
    defparam \por_say[7]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[8]~FF  (.D(n21), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[8]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[8]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[8]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[8]~FF .D_POLARITY = 1'b1;
    defparam \por_say[8]~FF .SR_SYNC = 1'b1;
    defparam \por_say[8]~FF .SR_VALUE = 1'b0;
    defparam \por_say[8]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[9]~FF  (.D(n20), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[9]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[9]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[9]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[9]~FF .D_POLARITY = 1'b1;
    defparam \por_say[9]~FF .SR_SYNC = 1'b1;
    defparam \por_say[9]~FF .SR_VALUE = 1'b0;
    defparam \por_say[9]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[10]~FF  (.D(n19), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[10]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[10]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[10]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[10]~FF .D_POLARITY = 1'b1;
    defparam \por_say[10]~FF .SR_SYNC = 1'b1;
    defparam \por_say[10]~FF .SR_VALUE = 1'b0;
    defparam \por_say[10]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[11]~FF  (.D(n18), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[11]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[11]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[11]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[11]~FF .D_POLARITY = 1'b1;
    defparam \por_say[11]~FF .SR_SYNC = 1'b1;
    defparam \por_say[11]~FF .SR_VALUE = 1'b0;
    defparam \por_say[11]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[12]~FF  (.D(n17), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[12]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[12]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[12]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[12]~FF .D_POLARITY = 1'b1;
    defparam \por_say[12]~FF .SR_SYNC = 1'b1;
    defparam \por_say[12]~FF .SR_VALUE = 1'b0;
    defparam \por_say[12]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[13]~FF  (.D(n16), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[13]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[13]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[13]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[13]~FF .D_POLARITY = 1'b1;
    defparam \por_say[13]~FF .SR_SYNC = 1'b1;
    defparam \por_say[13]~FF .SR_VALUE = 1'b0;
    defparam \por_say[13]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[14]~FF  (.D(n15), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[14]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[14]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[14]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[14]~FF .D_POLARITY = 1'b1;
    defparam \por_say[14]~FF .SR_SYNC = 1'b1;
    defparam \por_say[14]~FF .SR_VALUE = 1'b0;
    defparam \por_say[14]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[15]~FF  (.D(n14), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[15]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[15]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[15]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[15]~FF .D_POLARITY = 1'b1;
    defparam \por_say[15]~FF .SR_SYNC = 1'b1;
    defparam \por_say[15]~FF .SR_VALUE = 1'b0;
    defparam \por_say[15]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[16]~FF  (.D(n13), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[16]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[16]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[16]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[16]~FF .D_POLARITY = 1'b1;
    defparam \por_say[16]~FF .SR_SYNC = 1'b1;
    defparam \por_say[16]~FF .SR_VALUE = 1'b0;
    defparam \por_say[16]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[17]~FF  (.D(n12), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[17] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[17]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[17]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[17]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[17]~FF .D_POLARITY = 1'b1;
    defparam \por_say[17]~FF .SR_SYNC = 1'b1;
    defparam \por_say[17]~FF .SR_VALUE = 1'b0;
    defparam \por_say[17]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[18]~FF  (.D(n11), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[18] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[18]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[18]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[18]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[18]~FF .D_POLARITY = 1'b1;
    defparam \por_say[18]~FF .SR_SYNC = 1'b1;
    defparam \por_say[18]~FF .SR_VALUE = 1'b0;
    defparam \por_say[18]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[19]~FF  (.D(n10_2), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[19] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[19]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[19]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[19]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[19]~FF .D_POLARITY = 1'b1;
    defparam \por_say[19]~FF .SR_SYNC = 1'b1;
    defparam \por_say[19]~FF .SR_VALUE = 1'b0;
    defparam \por_say[19]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \por_say[20]~FF  (.D(n9_2), .CE(\por_say[20] ), .CLK(\clk_50~O ), 
           .SR(1'b0), .Q(\por_say[20] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b0, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \por_say[20]~FF .CLK_POLARITY = 1'b1;
    defparam \por_say[20]~FF .CE_POLARITY = 1'b0;
    defparam \por_say[20]~FF .SR_POLARITY = 1'b1;
    defparam \por_say[20]~FF .D_POLARITY = 1'b1;
    defparam \por_say[20]~FF .SR_SYNC = 1'b1;
    defparam \por_say[20]~FF .SR_VALUE = 1'b0;
    defparam \por_say[20]~FF .SR_SYNC_PRIORITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i8  (.I0(\u_buton/d5/counter[8] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n14 ), .O(\u_buton/d5/n38 ), .CO(\u_buton/d5/add_30/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i8 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i7  (.I0(\u_buton/d5/counter[7] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n12 ), .O(\u_buton/d5/n39 ), .CO(\u_buton/d5/add_30/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i7 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i14  (.I0(\u_lamba/fren_kalan_ms[13] ), 
            .I1(1'b1), .CI(\u_lamba/sub_62/add_2/n26 ), .O(\u_lamba/n417 ), 
            .CO(\u_lamba/sub_62/add_2/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i14 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i1  (.I0(\por_say[1] ), .I1(\por_say[0] ), .CI(1'b0), 
            .O(n28), .CO(\add_28/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i1 .I0_POLARITY = 1'b1;
    defparam \add_28/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i6  (.I0(\u_kumanda/u_cmd_parser/n27 ), 
            .I1(1'b0), .CI(\u_kumanda/u_cmd_parser/add_10/n10 ), .O(\u_kumanda/u_cmd_parser/n43 ), 
            .CO(\u_kumanda/u_cmd_parser/add_10/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i6 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i5  (.I0(\u_kumanda/u_cmd_parser/n28 ), 
            .I1(1'b0), .CI(\u_kumanda/u_cmd_parser/add_10/n8 ), .O(\u_kumanda/u_cmd_parser/n44 ), 
            .CO(\u_kumanda/u_cmd_parser/add_10/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i5 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i4  (.I0(\u_kumanda/u_cmd_parser/n29 ), 
            .I1(\u_kumanda/rx_data[3] ), .CI(\u_kumanda/u_cmd_parser/add_10/n6 ), 
            .O(\u_kumanda/u_cmd_parser/n45 ), .CO(\u_kumanda/u_cmd_parser/add_10/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i4 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i3  (.I0(\u_kumanda/u_cmd_parser/acc[1] ), 
            .I1(\u_kumanda/rx_data[2] ), .CI(\u_kumanda/u_cmd_parser/add_10/n4 ), 
            .O(\u_kumanda/u_cmd_parser/n46 ), .CO(\u_kumanda/u_cmd_parser/add_10/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i3 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i6  (.I0(\u_buton/d5/counter[6] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n10 ), .O(\u_buton/d5/n40 ), .CO(\u_buton/d5/add_30/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i6 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i5  (.I0(\u_buton/d5/counter[5] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n8 ), .O(\u_buton/d5/n41 ), .CO(\u_buton/d5/add_30/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i5 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i4  (.I0(\u_buton/d5/counter[4] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n6 ), .O(\u_buton/d5/n42 ), .CO(\u_buton/d5/add_30/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i4 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i13  (.I0(\u_lamba/fren_kalan_ms[12] ), 
            .I1(1'b1), .CI(\u_lamba/sub_62/add_2/n24 ), .O(\u_lamba/n418 ), 
            .CO(\u_lamba/sub_62/add_2/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i13 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_144/i14  (.I0(\u_kumanda/u_cmd_parser/acc[12] ), 
            .I1(\u_kumanda/u_cmd_parser/acc[10] ), .CI(\u_kumanda/u_cmd_parser/add_144/n26 ), 
            .O(\u_kumanda/u_cmd_parser/n19 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_144/i14 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_144/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_144/i13  (.I0(\u_kumanda/u_cmd_parser/acc[11] ), 
            .I1(\u_kumanda/u_cmd_parser/acc[9] ), .CI(\u_kumanda/u_cmd_parser/add_144/n24 ), 
            .O(\u_kumanda/u_cmd_parser/n20 ), .CO(\u_kumanda/u_cmd_parser/add_144/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_144/i13 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_144/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_144/i12  (.I0(\u_kumanda/u_cmd_parser/acc[10] ), 
            .I1(\u_kumanda/u_cmd_parser/acc[8] ), .CI(\u_kumanda/u_cmd_parser/add_144/n22 ), 
            .O(\u_kumanda/u_cmd_parser/n21 ), .CO(\u_kumanda/u_cmd_parser/add_144/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_144/i12 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_144/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_144/i11  (.I0(\u_kumanda/u_cmd_parser/acc[9] ), 
            .I1(\u_kumanda/u_cmd_parser/acc[7] ), .CI(\u_kumanda/u_cmd_parser/add_144/n20 ), 
            .O(\u_kumanda/u_cmd_parser/n22 ), .CO(\u_kumanda/u_cmd_parser/add_144/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_144/i11 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_144/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_144/i10  (.I0(\u_kumanda/u_cmd_parser/acc[8] ), 
            .I1(\u_kumanda/u_cmd_parser/acc[6] ), .CI(\u_kumanda/u_cmd_parser/add_144/n18 ), 
            .O(\u_kumanda/u_cmd_parser/n23 ), .CO(\u_kumanda/u_cmd_parser/add_144/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_144/i10 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_144/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i12  (.I0(\u_lamba/fren_kalan_ms[11] ), 
            .I1(1'b1), .CI(\u_lamba/sub_62/add_2/n22 ), .O(\u_lamba/n419 ), 
            .CO(\u_lamba/sub_62/add_2/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i12 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_144/i9  (.I0(\u_kumanda/u_cmd_parser/acc[7] ), 
            .I1(\u_kumanda/u_cmd_parser/acc[5] ), .CI(\u_kumanda/u_cmd_parser/add_144/n16 ), 
            .O(\u_kumanda/u_cmd_parser/n24 ), .CO(\u_kumanda/u_cmd_parser/add_144/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_144/i9 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_144/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i1  (.I0(\u_buton/d1/counter[1] ), .I1(\u_buton/d1/counter[0] ), 
            .CI(1'b0), .O(\u_buton/d1/n45 ), .CO(\u_buton/d1/add_30/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i1 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i11  (.I0(\u_lamba/fren_kalan_ms[10] ), 
            .I1(1'b1), .CI(\u_lamba/sub_62/add_2/n20 ), .O(\u_lamba/n420 ), 
            .CO(\u_lamba/sub_62/add_2/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i11 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i3  (.I0(\u_buton/d5/counter[3] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n4 ), .O(\u_buton/d5/n43 ), .CO(\u_buton/d5/add_30/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i3 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i1  (.I0(\u_buton/d2/counter[1] ), .I1(\u_buton/d2/counter[0] ), 
            .CI(1'b0), .O(\u_buton/d2/n45 ), .CO(\u_buton/d2/add_30/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i1 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i11  (.I0(\u_buton/d6/counter[11] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n20 ), .O(\u_buton/d6/n35 ), .CO(\u_buton/d6/add_30/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i11 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i10  (.I0(\u_lamba/fren_kalan_ms[9] ), .I1(1'b1), 
            .CI(\u_lamba/sub_62/add_2/n18 ), .O(\u_lamba/n421 ), .CO(\u_lamba/sub_62/add_2/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i10 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i9  (.I0(\u_lamba/fren_kalan_ms[8] ), .I1(1'b1), 
            .CI(\u_lamba/sub_62/add_2/n16 ), .O(\u_lamba/n422 ), .CO(\u_lamba/sub_62/add_2/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i9 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i1  (.I0(\u_buton/d3/counter[1] ), .I1(\u_buton/d3/counter[0] ), 
            .CI(1'b0), .O(\u_buton/d3/n45 ), .CO(\u_buton/d3/add_30/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i1 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i10  (.I0(\u_buton/d6/counter[10] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n18 ), .O(\u_buton/d6/n36 ), .CO(\u_buton/d6/add_30/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i10 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i8  (.I0(\u_lamba/fren_kalan_ms[7] ), .I1(1'b1), 
            .CI(\u_lamba/sub_62/add_2/n14 ), .O(\u_lamba/n423 ), .CO(\u_lamba/sub_62/add_2/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i8 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i7  (.I0(\u_lamba/fren_kalan_ms[6] ), .I1(1'b1), 
            .CI(\u_lamba/sub_62/add_2/n12 ), .O(\u_lamba/n424 ), .CO(\u_lamba/sub_62/add_2/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i7 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i1  (.I0(\u_buton/d4/counter[1] ), .I1(\u_buton/d4/counter[0] ), 
            .CI(1'b0), .O(\u_buton/d4/n45 ), .CO(\u_buton/d4/add_30/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i1 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i9  (.I0(\u_buton/d6/counter[9] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n16 ), .O(\u_buton/d6/n37 ), .CO(\u_buton/d6/add_30/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i9 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i6  (.I0(\u_lamba/fren_kalan_ms[5] ), .I1(1'b1), 
            .CI(\u_lamba/sub_62/add_2/n10 ), .O(\u_lamba/n425 ), .CO(\u_lamba/sub_62/add_2/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i6 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i5  (.I0(\u_lamba/fren_kalan_ms[4] ), .I1(1'b1), 
            .CI(\u_lamba/sub_62/add_2/n8 ), .O(\u_lamba/n426 ), .CO(\u_lamba/sub_62/add_2/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i5 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i1  (.I0(\u_buton/d5/counter[1] ), .I1(\u_buton/d5/counter[0] ), 
            .CI(1'b0), .O(\u_buton/d5/n45 ), .CO(\u_buton/d5/add_30/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i1 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i8  (.I0(\u_buton/d6/counter[8] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n14 ), .O(\u_buton/d6/n38 ), .CO(\u_buton/d6/add_30/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i8 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i4  (.I0(\u_lamba/fren_kalan_ms[3] ), .I1(1'b1), 
            .CI(\u_lamba/sub_62/add_2/n6 ), .O(\u_lamba/n427 ), .CO(\u_lamba/sub_62/add_2/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i4 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i3  (.I0(\u_lamba/fren_kalan_ms[2] ), .I1(1'b1), 
            .CI(\u_lamba/sub_62/add_2/n4 ), .O(\u_lamba/n428 ), .CO(\u_lamba/sub_62/add_2/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i3 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i1  (.I0(\u_buton/d6/counter[1] ), .I1(\u_buton/d6/counter[0] ), 
            .CI(1'b0), .O(\u_buton/d6/n45 ), .CO(\u_buton/d6/add_30/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i1 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i7  (.I0(\u_buton/d6/counter[7] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n12 ), .O(\u_buton/d6/n39 ), .CO(\u_buton/d6/add_30/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i7 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i2  (.I0(\u_lamba/fren_kalan_ms[1] ), .I1(1'b1), 
            .CI(\u_lamba/sub_62/add_2/n2 ), .O(\u_lamba/n429 ), .CO(\u_lamba/sub_62/add_2/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i2 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i1  (.I0(\u_kumanda/bekci_sayac[1] ), .I1(\u_kumanda/bekci_sayac[0] ), 
            .CI(1'b0), .O(\u_kumanda/n211 ), .CO(\u_kumanda/add_38/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i1 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i6  (.I0(\u_buton/d6/counter[6] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n10 ), .O(\u_buton/d6/n40 ), .CO(\u_buton/d6/add_30/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i6 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i17  (.I0(\sol_motor[15] ), .I1(\sag_motor[15] ), 
            .CI(\u_lamba/add_55/n32 ), .O(\u_lamba/toplam[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i17 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i17 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i16  (.I0(\sol_motor[15] ), .I1(\sag_motor[15] ), 
            .CI(\u_lamba/add_55/n30 ), .O(\u_lamba/toplam[15] ), .CO(\u_lamba/add_55/n32 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i16 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i15  (.I0(\sol_motor[14] ), .I1(\sag_motor[14] ), 
            .CI(\u_lamba/add_55/n28 ), .O(\u_lamba/toplam[14] ), .CO(\u_lamba/add_55/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i15 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i14  (.I0(\sol_motor[13] ), .I1(\sag_motor[13] ), 
            .CI(\u_lamba/add_55/n26 ), .O(\u_lamba/toplam[13] ), .CO(\u_lamba/add_55/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i14 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i13  (.I0(\sol_motor[12] ), .I1(\sag_motor[12] ), 
            .CI(\u_lamba/add_55/n24 ), .O(\u_lamba/toplam[12] ), .CO(\u_lamba/add_55/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i13 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_144/i8  (.I0(\u_kumanda/u_cmd_parser/acc[6] ), 
            .I1(\u_kumanda/u_cmd_parser/acc[4] ), .CI(\u_kumanda/u_cmd_parser/add_144/n14 ), 
            .O(\u_kumanda/u_cmd_parser/n25 ), .CO(\u_kumanda/u_cmd_parser/add_144/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_144/i8 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_144/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i12  (.I0(\sol_motor[11] ), .I1(\sag_motor[11] ), 
            .CI(\u_lamba/add_55/n22 ), .O(\u_lamba/toplam[11] ), .CO(\u_lamba/add_55/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i12 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i11  (.I0(\sol_motor[10] ), .I1(\sag_motor[10] ), 
            .CI(\u_lamba/add_55/n20 ), .O(\u_lamba/toplam[10] ), .CO(\u_lamba/add_55/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i11 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_144/i7  (.I0(\u_kumanda/u_cmd_parser/acc[5] ), 
            .I1(\u_kumanda/u_cmd_parser/acc[3] ), .CI(\u_kumanda/u_cmd_parser/add_144/n12 ), 
            .O(\u_kumanda/u_cmd_parser/n26 ), .CO(\u_kumanda/u_cmd_parser/add_144/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_144/i7 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_144/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_144/i6  (.I0(\u_kumanda/u_cmd_parser/acc[4] ), 
            .I1(\u_kumanda/u_cmd_parser/acc[2] ), .CI(\u_kumanda/u_cmd_parser/add_144/n10 ), 
            .O(\u_kumanda/u_cmd_parser/n27 ), .CO(\u_kumanda/u_cmd_parser/add_144/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_144/i6 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_144/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_144/i4  (.I0(\u_kumanda/u_cmd_parser/acc[2] ), 
            .I1(\u_kumanda/u_cmd_parser/acc[0] ), .CI(1'b0), .O(\u_kumanda/u_cmd_parser/n29 ), 
            .CO(\u_kumanda/u_cmd_parser/add_144/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_144/i4 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_144/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i10  (.I0(\sol_motor[9] ), .I1(\sag_motor[9] ), 
            .CI(\u_lamba/add_55/n18 ), .O(\u_lamba/toplam[9] ), .CO(\u_lamba/add_55/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i10 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i2  (.I0(\u_buton/d5/counter[2] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n2 ), .O(\u_buton/d5/n44 ), .CO(\u_buton/d5/add_30/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i2 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_144/i5  (.I0(\u_kumanda/u_cmd_parser/acc[3] ), 
            .I1(\u_kumanda/u_cmd_parser/acc[1] ), .CI(\u_kumanda/u_cmd_parser/add_144/n8 ), 
            .O(\u_kumanda/u_cmd_parser/n28 ), .CO(\u_kumanda/u_cmd_parser/add_144/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_144/i5 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_144/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i9  (.I0(\sol_motor[8] ), .I1(\sag_motor[8] ), 
            .CI(\u_lamba/add_55/n16 ), .O(\u_lamba/toplam[8] ), .CO(\u_lamba/add_55/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i9 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i5  (.I0(\u_buton/d6/counter[5] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n8 ), .O(\u_buton/d6/n41 ), .CO(\u_buton/d6/add_30/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i5 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i8  (.I0(\sol_motor[7] ), .I1(\sag_motor[7] ), 
            .CI(\u_lamba/add_55/n14 ), .O(\u_lamba/toplam[7] ), .CO(\u_lamba/add_55/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i8 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i7  (.I0(\sol_motor[6] ), .I1(\sag_motor[6] ), 
            .CI(\u_lamba/add_55/n12 ), .O(\u_lamba/toplam[6] ), .CO(\u_lamba/add_55/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i7 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i6  (.I0(\sol_motor[5] ), .I1(\sag_motor[5] ), 
            .CI(\u_lamba/add_55/n10 ), .O(\u_lamba/toplam[5] ), .CO(\u_lamba/add_55/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i6 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i5  (.I0(\sol_motor[4] ), .I1(\sag_motor[4] ), 
            .CI(\u_lamba/add_55/n8 ), .O(\u_lamba/toplam[4] ), .CO(\u_lamba/add_55/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i5 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i31  (.I0(\u_buton/d4/counter[31] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n60 ), .O(\u_buton/d4/n15 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i31 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i31 .I1_POLARITY = 1'b1;
    EFX_ADD \add_30/i9  (.I0(\pwm_sayac[9] ), .I1(1'b0), .CI(\add_30/n16 ), 
            .O(n81), .CO(\add_30/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(77)
    defparam \add_30/i9 .I0_POLARITY = 1'b1;
    defparam \add_30/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i4  (.I0(\sol_motor[3] ), .I1(\sag_motor[3] ), 
            .CI(\u_lamba/add_55/n6 ), .O(\u_lamba/toplam[3] ), .CO(\u_lamba/add_55/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i4 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i3  (.I0(\sol_motor[2] ), .I1(\sag_motor[2] ), 
            .CI(\u_lamba/add_55/n4 ), .O(\u_lamba/toplam[2] ), .CO(\u_lamba/add_55/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i3 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i30  (.I0(\u_buton/d4/counter[30] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n58 ), .O(\u_buton/d4/n16 ), .CO(\u_buton/d4/add_30/n60 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i30 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i30 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i2  (.I0(\sol_motor[1] ), .I1(\sag_motor[1] ), 
            .CI(\u_lamba/add_55/n2 ), .O(\u_lamba/toplam[1] ), .CO(\u_lamba/add_55/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i2 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_119/i8  (.I0(\u_lamba/s_15hz[8] ), .I1(1'b0), .CI(\u_lamba/add_119/n14 ), 
            .O(\u_lamba/n160 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(79)
    defparam \u_lamba/add_119/i8 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_119/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_119/i7  (.I0(\u_lamba/s_15hz[7] ), .I1(1'b0), .CI(\u_lamba/add_119/n12 ), 
            .O(\u_lamba/n161 ), .CO(\u_lamba/add_119/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(79)
    defparam \u_lamba/add_119/i7 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_119/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_119/i6  (.I0(\u_lamba/s_15hz[6] ), .I1(1'b0), .CI(\u_lamba/add_119/n10 ), 
            .O(\u_lamba/n162 ), .CO(\u_lamba/add_119/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(79)
    defparam \u_lamba/add_119/i6 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_119/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_119/i5  (.I0(\u_lamba/s_15hz[5] ), .I1(1'b0), .CI(\u_lamba/add_119/n8 ), 
            .O(\u_lamba/n163 ), .CO(\u_lamba/add_119/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(79)
    defparam \u_lamba/add_119/i5 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_119/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i29  (.I0(\u_buton/d4/counter[29] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n56 ), .O(\u_buton/d4/n17 ), .CO(\u_buton/d4/add_30/n58 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i29 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i29 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i28  (.I0(\u_buton/d4/counter[28] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n54 ), .O(\u_buton/d4/n18 ), .CO(\u_buton/d4/add_30/n56 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i28 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i28 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i27  (.I0(\u_buton/d4/counter[27] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n52 ), .O(\u_buton/d4/n19 ), .CO(\u_buton/d4/add_30/n54 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i27 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i27 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i26  (.I0(\u_buton/d4/counter[26] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n50 ), .O(\u_buton/d4/n20 ), .CO(\u_buton/d4/add_30/n52 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i26 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i26 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i25  (.I0(\u_buton/d4/counter[25] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n48 ), .O(\u_buton/d4/n21 ), .CO(\u_buton/d4/add_30/n50 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i25 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i25 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i24  (.I0(\u_buton/d4/counter[24] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n46 ), .O(\u_buton/d4/n22 ), .CO(\u_buton/d4/add_30/n48 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i24 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i24 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_119/i4  (.I0(\u_lamba/s_15hz[4] ), .I1(1'b0), .CI(\u_lamba/add_119/n6 ), 
            .O(\u_lamba/n164 ), .CO(\u_lamba/add_119/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(79)
    defparam \u_lamba/add_119/i4 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_119/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_119/i3  (.I0(\u_lamba/s_15hz[3] ), .I1(1'b0), .CI(\u_lamba/add_119/n4 ), 
            .O(\u_lamba/n165 ), .CO(\u_lamba/add_119/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(79)
    defparam \u_lamba/add_119/i3 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_119/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i23  (.I0(\u_buton/d4/counter[23] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n44 ), .O(\u_buton/d4/n23 ), .CO(\u_buton/d4/add_30/n46 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i23 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i23 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i22  (.I0(\u_buton/d4/counter[22] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n42 ), .O(\u_buton/d4/n24 ), .CO(\u_buton/d4/add_30/n44 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i22 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i22 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i21  (.I0(\u_buton/d4/counter[21] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n40 ), .O(\u_buton/d4/n25 ), .CO(\u_buton/d4/add_30/n42 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i21 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i21 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i20  (.I0(\u_buton/d4/counter[20] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n38 ), .O(\u_buton/d4/n26 ), .CO(\u_buton/d4/add_30/n40 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i20 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i20 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i19  (.I0(\u_buton/d4/counter[19] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n36 ), .O(\u_buton/d4/n27 ), .CO(\u_buton/d4/add_30/n38 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i19 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i19 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i18  (.I0(\u_buton/d4/counter[18] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n34 ), .O(\u_buton/d4/n28 ), .CO(\u_buton/d4/add_30/n36 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i18 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i18 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i17  (.I0(\u_buton/d4/counter[17] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n32 ), .O(\u_buton/d4/n29 ), .CO(\u_buton/d4/add_30/n34 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i17 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i17 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i16  (.I0(\u_buton/d4/counter[16] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n30 ), .O(\u_buton/d4/n30 ), .CO(\u_buton/d4/add_30/n32 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i16 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i15  (.I0(\u_buton/d4/counter[15] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n28 ), .O(\u_buton/d4/n31 ), .CO(\u_buton/d4/add_30/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i15 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i14  (.I0(\u_buton/d4/counter[14] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n26 ), .O(\u_buton/d4/n32 ), .CO(\u_buton/d4/add_30/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i14 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i13  (.I0(\u_buton/d4/counter[13] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n24 ), .O(\u_buton/d4/n33 ), .CO(\u_buton/d4/add_30/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i13 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i12  (.I0(\u_buton/d4/counter[12] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n22 ), .O(\u_buton/d4/n34 ), .CO(\u_buton/d4/add_30/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i12 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i11  (.I0(\u_buton/d4/counter[11] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n20 ), .O(\u_buton/d4/n35 ), .CO(\u_buton/d4/add_30/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i11 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i10  (.I0(\u_buton/d4/counter[10] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n18 ), .O(\u_buton/d4/n36 ), .CO(\u_buton/d4/add_30/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i10 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i9  (.I0(\u_buton/d4/counter[9] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n16 ), .O(\u_buton/d4/n37 ), .CO(\u_buton/d4/add_30/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i9 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i8  (.I0(\u_buton/d4/counter[8] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n14 ), .O(\u_buton/d4/n38 ), .CO(\u_buton/d4/add_30/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i8 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i7  (.I0(\u_buton/d4/counter[7] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n12 ), .O(\u_buton/d4/n39 ), .CO(\u_buton/d4/add_30/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i7 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i6  (.I0(\u_buton/d4/counter[6] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n10 ), .O(\u_buton/d4/n40 ), .CO(\u_buton/d4/add_30/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i6 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i5  (.I0(\u_buton/d4/counter[5] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n8 ), .O(\u_buton/d4/n41 ), .CO(\u_buton/d4/add_30/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i5 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i4  (.I0(\u_buton/d4/counter[4] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n6 ), .O(\u_buton/d4/n42 ), .CO(\u_buton/d4/add_30/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i4 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i3  (.I0(\u_buton/d4/counter[3] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n4 ), .O(\u_buton/d4/n43 ), .CO(\u_buton/d4/add_30/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i3 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_119/i2  (.I0(\u_lamba/s_15hz[2] ), .I1(1'b0), .CI(\u_lamba/add_119/n2 ), 
            .O(\u_lamba/n166 ), .CO(\u_lamba/add_119/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(79)
    defparam \u_lamba/add_119/i2 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_119/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d4/add_30/i2  (.I0(\u_buton/d4/counter[2] ), .I1(1'b0), 
            .CI(\u_buton/d4/add_30/n2 ), .O(\u_buton/d4/n44 ), .CO(\u_buton/d4/add_30/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d4/add_30/i2 .I0_POLARITY = 1'b1;
    defparam \u_buton/d4/add_30/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i31  (.I0(\u_buton/d3/counter[31] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n60 ), .O(\u_buton/d3/n15 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i31 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i31 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i30  (.I0(\u_buton/d3/counter[30] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n58 ), .O(\u_buton/d3/n16 ), .CO(\u_buton/d3/add_30/n60 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i30 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i30 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i29  (.I0(\u_buton/d3/counter[29] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n56 ), .O(\u_buton/d3/n17 ), .CO(\u_buton/d3/add_30/n58 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i29 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i29 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i28  (.I0(\u_buton/d3/counter[28] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n54 ), .O(\u_buton/d3/n18 ), .CO(\u_buton/d3/add_30/n56 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i28 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i28 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i27  (.I0(\u_buton/d3/counter[27] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n52 ), .O(\u_buton/d3/n19 ), .CO(\u_buton/d3/add_30/n54 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i27 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i27 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i26  (.I0(\u_buton/d3/counter[26] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n50 ), .O(\u_buton/d3/n20 ), .CO(\u_buton/d3/add_30/n52 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i26 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i26 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i25  (.I0(\u_buton/d3/counter[25] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n48 ), .O(\u_buton/d3/n21 ), .CO(\u_buton/d3/add_30/n50 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i25 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i25 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_117/i8  (.I0(\u_lamba/s_4hz[8] ), .I1(1'b0), .CI(\u_lamba/add_117/n14 ), 
            .O(\u_lamba/n136 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(76)
    defparam \u_lamba/add_117/i8 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_117/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_117/i7  (.I0(\u_lamba/s_4hz[7] ), .I1(1'b0), .CI(\u_lamba/add_117/n12 ), 
            .O(\u_lamba/n137 ), .CO(\u_lamba/add_117/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(76)
    defparam \u_lamba/add_117/i7 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_117/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_117/i6  (.I0(\u_lamba/s_4hz[6] ), .I1(1'b0), .CI(\u_lamba/add_117/n10 ), 
            .O(\u_lamba/n138 ), .CO(\u_lamba/add_117/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(76)
    defparam \u_lamba/add_117/i6 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_117/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_117/i5  (.I0(\u_lamba/s_4hz[5] ), .I1(1'b0), .CI(\u_lamba/add_117/n8 ), 
            .O(\u_lamba/n139 ), .CO(\u_lamba/add_117/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(76)
    defparam \u_lamba/add_117/i5 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_117/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i24  (.I0(\u_buton/d3/counter[24] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n46 ), .O(\u_buton/d3/n22 ), .CO(\u_buton/d3/add_30/n48 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i24 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i24 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i23  (.I0(\u_buton/d3/counter[23] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n44 ), .O(\u_buton/d3/n23 ), .CO(\u_buton/d3/add_30/n46 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i23 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i23 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i22  (.I0(\u_buton/d3/counter[22] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n42 ), .O(\u_buton/d3/n24 ), .CO(\u_buton/d3/add_30/n44 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i22 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i22 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i21  (.I0(\u_buton/d3/counter[21] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n40 ), .O(\u_buton/d3/n25 ), .CO(\u_buton/d3/add_30/n42 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i21 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i21 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i20  (.I0(\u_buton/d3/counter[20] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n38 ), .O(\u_buton/d3/n26 ), .CO(\u_buton/d3/add_30/n40 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i20 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i20 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i19  (.I0(\u_buton/d3/counter[19] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n36 ), .O(\u_buton/d3/n27 ), .CO(\u_buton/d3/add_30/n38 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i19 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i19 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i18  (.I0(\u_buton/d3/counter[18] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n34 ), .O(\u_buton/d3/n28 ), .CO(\u_buton/d3/add_30/n36 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i18 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i18 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i17  (.I0(\u_buton/d3/counter[17] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n32 ), .O(\u_buton/d3/n29 ), .CO(\u_buton/d3/add_30/n34 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i17 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i17 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i16  (.I0(\u_buton/d3/counter[16] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n30 ), .O(\u_buton/d3/n30 ), .CO(\u_buton/d3/add_30/n32 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i16 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i15  (.I0(\u_buton/d3/counter[15] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n28 ), .O(\u_buton/d3/n31 ), .CO(\u_buton/d3/add_30/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i15 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i14  (.I0(\u_buton/d3/counter[14] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n26 ), .O(\u_buton/d3/n32 ), .CO(\u_buton/d3/add_30/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i14 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i13  (.I0(\u_buton/d3/counter[13] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n24 ), .O(\u_buton/d3/n33 ), .CO(\u_buton/d3/add_30/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i13 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i12  (.I0(\u_buton/d3/counter[12] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n22 ), .O(\u_buton/d3/n34 ), .CO(\u_buton/d3/add_30/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i12 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i11  (.I0(\u_buton/d3/counter[11] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n20 ), .O(\u_buton/d3/n35 ), .CO(\u_buton/d3/add_30/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i11 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i10  (.I0(\u_buton/d3/counter[10] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n18 ), .O(\u_buton/d3/n36 ), .CO(\u_buton/d3/add_30/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i10 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i9  (.I0(\u_buton/d3/counter[9] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n16 ), .O(\u_buton/d3/n37 ), .CO(\u_buton/d3/add_30/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i9 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i8  (.I0(\u_buton/d3/counter[8] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n14 ), .O(\u_buton/d3/n38 ), .CO(\u_buton/d3/add_30/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i8 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i7  (.I0(\u_buton/d3/counter[7] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n12 ), .O(\u_buton/d3/n39 ), .CO(\u_buton/d3/add_30/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i7 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i23  (.I0(\u_kumanda/bekci_sayac[23] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n44 ), .O(\u_kumanda/n189 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i23 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i23 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i22  (.I0(\u_kumanda/bekci_sayac[22] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n42 ), .O(\u_kumanda/n190 ), .CO(\u_kumanda/add_38/n44 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i22 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i22 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i21  (.I0(\u_kumanda/bekci_sayac[21] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n40 ), .O(\u_kumanda/n191 ), .CO(\u_kumanda/add_38/n42 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i21 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i21 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i20  (.I0(\u_kumanda/bekci_sayac[20] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n38 ), .O(\u_kumanda/n192 ), .CO(\u_kumanda/add_38/n40 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i20 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i20 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i19  (.I0(\u_kumanda/bekci_sayac[19] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n36 ), .O(\u_kumanda/n193 ), .CO(\u_kumanda/add_38/n38 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i19 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i19 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i18  (.I0(\u_kumanda/bekci_sayac[18] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n34 ), .O(\u_kumanda/n194 ), .CO(\u_kumanda/add_38/n36 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i18 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i18 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i8  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n10 ), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n14 ), .O(\u_kumanda/u_map_y/n178 ), 
            .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i8 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i2  (.I0(\u_kumanda/u_cmd_parser/acc[0] ), 
            .I1(\u_kumanda/rx_data[1] ), .CI(1'b0), .O(\u_kumanda/u_cmd_parser/n47 ), 
            .CO(\u_kumanda/u_cmd_parser/add_10/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i2 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i1  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n17 ), 
            .CI(n2500), .O(\u_kumanda/u_map_x/n185 ), .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i1 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_117/i4  (.I0(\u_lamba/s_4hz[4] ), .I1(1'b0), .CI(\u_lamba/add_117/n6 ), 
            .O(\u_lamba/n140 ), .CO(\u_lamba/add_117/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(76)
    defparam \u_lamba/add_117/i4 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_117/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_117/i3  (.I0(\u_lamba/s_4hz[3] ), .I1(1'b0), .CI(\u_lamba/add_117/n4 ), 
            .O(\u_lamba/n141 ), .CO(\u_lamba/add_117/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(76)
    defparam \u_lamba/add_117/i3 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_117/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_117/i2  (.I0(\u_lamba/s_4hz[2] ), .I1(1'b0), .CI(\u_lamba/add_117/n2 ), 
            .O(\u_lamba/n142 ), .CO(\u_lamba/add_117/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(76)
    defparam \u_lamba/add_117/i2 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_117/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i4  (.I0(\u_buton/d6/counter[4] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n6 ), .O(\u_buton/d6/n42 ), .CO(\u_buton/d6/add_30/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i4 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_115/i8  (.I0(\u_lamba/s_1hz[8] ), .I1(1'b0), .CI(\u_lamba/add_115/n14 ), 
            .O(\u_lamba/n112 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(73)
    defparam \u_lamba/add_115/i8 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_115/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_115/i7  (.I0(\u_lamba/s_1hz[7] ), .I1(1'b0), .CI(\u_lamba/add_115/n12 ), 
            .O(\u_lamba/n113 ), .CO(\u_lamba/add_115/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(73)
    defparam \u_lamba/add_115/i7 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_115/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_115/i6  (.I0(\u_lamba/s_1hz[6] ), .I1(1'b0), .CI(\u_lamba/add_115/n10 ), 
            .O(\u_lamba/n114 ), .CO(\u_lamba/add_115/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(73)
    defparam \u_lamba/add_115/i6 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_115/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_115/i5  (.I0(\u_lamba/s_1hz[5] ), .I1(1'b0), .CI(\u_lamba/add_115/n8 ), 
            .O(\u_lamba/n115 ), .CO(\u_lamba/add_115/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(73)
    defparam \u_lamba/add_115/i5 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_115/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i17  (.I0(\u_kumanda/bekci_sayac[17] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n32 ), .O(\u_kumanda/n195 ), .CO(\u_kumanda/add_38/n34 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i17 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i17 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i16  (.I0(\u_kumanda/bekci_sayac[16] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n30 ), .O(\u_kumanda/n196 ), .CO(\u_kumanda/add_38/n32 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i16 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i6  (.I0(\u_buton/d3/counter[6] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n10 ), .O(\u_buton/d3/n40 ), .CO(\u_buton/d3/add_30/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i6 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i15  (.I0(\u_kumanda/bekci_sayac[15] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n28 ), .O(\u_kumanda/n197 ), .CO(\u_kumanda/add_38/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i15 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i5  (.I0(\u_buton/d3/counter[5] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n8 ), .O(\u_buton/d3/n41 ), .CO(\u_buton/d3/add_30/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i5 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_115/i4  (.I0(\u_lamba/s_1hz[4] ), .I1(1'b0), .CI(\u_lamba/add_115/n6 ), 
            .O(\u_lamba/n116 ), .CO(\u_lamba/add_115/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(73)
    defparam \u_lamba/add_115/i4 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_115/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_115/i3  (.I0(\u_lamba/s_1hz[3] ), .I1(1'b0), .CI(\u_lamba/add_115/n4 ), 
            .O(\u_lamba/n117 ), .CO(\u_lamba/add_115/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(73)
    defparam \u_lamba/add_115/i3 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_115/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_115/i2  (.I0(\u_lamba/s_1hz[2] ), .I1(1'b0), .CI(\u_lamba/add_115/n2 ), 
            .O(\u_lamba/n118 ), .CO(\u_lamba/add_115/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(73)
    defparam \u_lamba/add_115/i2 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_115/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i31  (.I0(\u_lamba/tik_sayac[31] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n60 ), .O(\u_lamba/n9 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i31 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i31 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i30  (.I0(\u_lamba/tik_sayac[30] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n58 ), .O(\u_lamba/n10 ), .CO(\u_lamba/add_112/n60 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i30 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i30 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i29  (.I0(\u_lamba/tik_sayac[29] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n56 ), .O(\u_lamba/n11 ), .CO(\u_lamba/add_112/n58 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i29 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i29 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i28  (.I0(\u_lamba/tik_sayac[28] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n54 ), .O(\u_lamba/n12 ), .CO(\u_lamba/add_112/n56 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i28 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i28 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i27  (.I0(\u_lamba/tik_sayac[27] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n52 ), .O(\u_lamba/n13 ), .CO(\u_lamba/add_112/n54 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i27 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i27 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i26  (.I0(\u_lamba/tik_sayac[26] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n50 ), .O(\u_lamba/n14 ), .CO(\u_lamba/add_112/n52 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i26 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i26 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i25  (.I0(\u_lamba/tik_sayac[25] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n48 ), .O(\u_lamba/n15 ), .CO(\u_lamba/add_112/n50 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i25 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i25 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i24  (.I0(\u_lamba/tik_sayac[24] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n46 ), .O(\u_lamba/n16 ), .CO(\u_lamba/add_112/n48 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i24 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i24 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i23  (.I0(\u_lamba/tik_sayac[23] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n44 ), .O(\u_lamba/n17 ), .CO(\u_lamba/add_112/n46 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i23 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i23 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i22  (.I0(\u_lamba/tik_sayac[22] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n42 ), .O(\u_lamba/n18 ), .CO(\u_lamba/add_112/n44 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i22 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i22 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i21  (.I0(\u_lamba/tik_sayac[21] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n40 ), .O(\u_lamba/n19 ), .CO(\u_lamba/add_112/n42 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i21 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i21 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i20  (.I0(\u_lamba/tik_sayac[20] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n38 ), .O(\u_lamba/n20 ), .CO(\u_lamba/add_112/n40 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i20 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i20 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i4  (.I0(\u_buton/d3/counter[4] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n6 ), .O(\u_buton/d3/n42 ), .CO(\u_buton/d3/add_30/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i4 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i3  (.I0(\u_buton/d3/counter[3] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n4 ), .O(\u_buton/d3/n43 ), .CO(\u_buton/d3/add_30/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i3 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d3/add_30/i2  (.I0(\u_buton/d3/counter[2] ), .I1(1'b0), 
            .CI(\u_buton/d3/add_30/n2 ), .O(\u_buton/d3/n44 ), .CO(\u_buton/d3/add_30/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d3/add_30/i2 .I0_POLARITY = 1'b1;
    defparam \u_buton/d3/add_30/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i19  (.I0(\u_lamba/tik_sayac[19] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n36 ), .O(\u_lamba/n21 ), .CO(\u_lamba/add_112/n38 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i19 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i19 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i18  (.I0(\u_lamba/tik_sayac[18] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n34 ), .O(\u_lamba/n22 ), .CO(\u_lamba/add_112/n36 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i18 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i18 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i17  (.I0(\u_lamba/tik_sayac[17] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n32 ), .O(\u_lamba/n23 ), .CO(\u_lamba/add_112/n34 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i17 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i17 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i16  (.I0(\u_lamba/tik_sayac[16] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n30 ), .O(\u_lamba/n24 ), .CO(\u_lamba/add_112/n32 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i16 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i15  (.I0(\u_lamba/tik_sayac[15] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n28 ), .O(\u_lamba/n25 ), .CO(\u_lamba/add_112/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i15 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i14  (.I0(\u_lamba/tik_sayac[14] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n26 ), .O(\u_lamba/n26 ), .CO(\u_lamba/add_112/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i14 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i13  (.I0(\u_lamba/tik_sayac[13] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n24 ), .O(\u_lamba/n27 ), .CO(\u_lamba/add_112/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i13 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i12  (.I0(\u_lamba/tik_sayac[12] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n22 ), .O(\u_lamba/n28 ), .CO(\u_lamba/add_112/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i12 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i11  (.I0(\u_lamba/tik_sayac[11] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n20 ), .O(\u_lamba/n29 ), .CO(\u_lamba/add_112/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i11 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i10  (.I0(\u_lamba/tik_sayac[10] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n18 ), .O(\u_lamba/n30 ), .CO(\u_lamba/add_112/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i10 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i9  (.I0(\u_lamba/tik_sayac[9] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n16 ), .O(\u_lamba/n31 ), .CO(\u_lamba/add_112/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i9 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i8  (.I0(\u_lamba/tik_sayac[8] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n14 ), .O(\u_lamba/n32 ), .CO(\u_lamba/add_112/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i8 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i7  (.I0(\u_lamba/tik_sayac[7] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n12 ), .O(\u_lamba/n33 ), .CO(\u_lamba/add_112/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i7 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i6  (.I0(\u_lamba/tik_sayac[6] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n10 ), .O(\u_lamba/n34 ), .CO(\u_lamba/add_112/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i6 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i5  (.I0(\u_lamba/tik_sayac[5] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n8 ), .O(\u_lamba/n35 ), .CO(\u_lamba/add_112/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i5 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i4  (.I0(\u_lamba/tik_sayac[4] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n6 ), .O(\u_lamba/n36 ), .CO(\u_lamba/add_112/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i4 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i3  (.I0(\u_lamba/tik_sayac[3] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n4 ), .O(\u_lamba/n37 ), .CO(\u_lamba/add_112/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i3 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_112/i2  (.I0(\u_lamba/tik_sayac[2] ), .I1(1'b0), 
            .CI(\u_lamba/add_112/n2 ), .O(\u_lamba/n38 ), .CO(\u_lamba/add_112/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i2 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i16  (.I0(\u_sag_motor/bekle[16] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n30 ), .O(\u_sag_motor/n141 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i16 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i15  (.I0(\u_sag_motor/bekle[15] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n28 ), .O(\u_sag_motor/n142 ), .CO(\u_sag_motor/add_132/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i15 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i14  (.I0(\u_sag_motor/bekle[14] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n26 ), .O(\u_sag_motor/n143 ), .CO(\u_sag_motor/add_132/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i14 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i13  (.I0(\u_sag_motor/bekle[13] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n24 ), .O(\u_sag_motor/n144 ), .CO(\u_sag_motor/add_132/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i13 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i12  (.I0(\u_sag_motor/bekle[12] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n22 ), .O(\u_sag_motor/n145 ), .CO(\u_sag_motor/add_132/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i12 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i11  (.I0(\u_sag_motor/bekle[11] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n20 ), .O(\u_sag_motor/n146 ), .CO(\u_sag_motor/add_132/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i11 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i10  (.I0(\u_sag_motor/bekle[10] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n18 ), .O(\u_sag_motor/n147 ), .CO(\u_sag_motor/add_132/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i10 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i9  (.I0(\u_sag_motor/bekle[9] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n16 ), .O(\u_sag_motor/n148 ), .CO(\u_sag_motor/add_132/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i9 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i8  (.I0(\u_sag_motor/bekle[8] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n14 ), .O(\u_sag_motor/n149 ), .CO(\u_sag_motor/add_132/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i8 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i7  (.I0(\u_sag_motor/bekle[7] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n12 ), .O(\u_sag_motor/n150 ), .CO(\u_sag_motor/add_132/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i7 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i6  (.I0(\u_sag_motor/bekle[6] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n10 ), .O(\u_sag_motor/n151 ), .CO(\u_sag_motor/add_132/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i6 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i7  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n11 ), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n12 ), .O(\u_kumanda/u_map_y/n179 ), 
            .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i7 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i14  (.I0(\u_kumanda/bekci_sayac[14] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n26 ), .O(\u_kumanda/n198 ), .CO(\u_kumanda/add_38/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i14 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i13  (.I0(\u_kumanda/bekci_sayac[13] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n24 ), .O(\u_kumanda/n199 ), .CO(\u_kumanda/add_38/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i13 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i6  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n12 ), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n10 ), .O(\u_kumanda/u_map_y/n180 ), 
            .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i6 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i5  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n13 ), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n8 ), .O(\u_kumanda/u_map_y/n181 ), 
            .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i5 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i1  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n17 ), 
            .CI(n2501), .O(\u_kumanda/u_map_y/n185 ), .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i1 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i4  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n14 ), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n6 ), .O(\u_kumanda/u_map_y/n182 ), 
            .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i4 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i3  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n15 ), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n4 ), .O(\u_kumanda/u_map_y/n183 ), 
            .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i3 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i31  (.I0(\u_buton/d2/counter[31] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n60 ), .O(\u_buton/d2/n15 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i31 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i31 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i2  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n16 ), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n2 ), .O(\u_kumanda/u_map_y/n184 ), 
            .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i2 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i12  (.I0(\u_kumanda/bekci_sayac[12] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n22 ), .O(\u_kumanda/n200 ), .CO(\u_kumanda/add_38/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i12 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/add_3/i1  (.I0(\u_secici/gaz[0] ), .I1(\u_secici/direksiyon[0] ), 
            .CI(1'b0), .O(\u_secici/u_mixer/sol_ham[0] ), .CO(\u_secici/u_mixer/add_3/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i1 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i30  (.I0(\u_buton/d2/counter[30] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n58 ), .O(\u_buton/d2/n16 ), .CO(\u_buton/d2/add_30/n60 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i30 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i30 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i5  (.I0(\u_sag_motor/bekle[5] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n8 ), .O(\u_sag_motor/n152 ), .CO(\u_sag_motor/add_132/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i5 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i29  (.I0(\u_buton/d2/counter[29] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n56 ), .O(\u_buton/d2/n17 ), .CO(\u_buton/d2/add_30/n58 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i29 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i29 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i28  (.I0(\u_buton/d2/counter[28] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n54 ), .O(\u_buton/d2/n18 ), .CO(\u_buton/d2/add_30/n56 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i28 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i28 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i27  (.I0(\u_buton/d2/counter[27] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n52 ), .O(\u_buton/d2/n19 ), .CO(\u_buton/d2/add_30/n54 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i27 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i27 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i26  (.I0(\u_buton/d2/counter[26] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n50 ), .O(\u_buton/d2/n20 ), .CO(\u_buton/d2/add_30/n52 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i26 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i26 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i25  (.I0(\u_buton/d2/counter[25] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n48 ), .O(\u_buton/d2/n21 ), .CO(\u_buton/d2/add_30/n50 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i25 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i25 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i11  (.I0(\u_kumanda/bekci_sayac[11] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n20 ), .O(\u_kumanda/n201 ), .CO(\u_kumanda/add_38/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i11 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i24  (.I0(\u_buton/d2/counter[24] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n46 ), .O(\u_buton/d2/n22 ), .CO(\u_buton/d2/add_30/n48 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i24 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i24 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i23  (.I0(\u_buton/d2/counter[23] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n44 ), .O(\u_buton/d2/n23 ), .CO(\u_buton/d2/add_30/n46 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i23 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i23 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i22  (.I0(\u_buton/d2/counter[22] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n42 ), .O(\u_buton/d2/n24 ), .CO(\u_buton/d2/add_30/n44 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i22 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i22 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i21  (.I0(\u_buton/d2/counter[21] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n40 ), .O(\u_buton/d2/n25 ), .CO(\u_buton/d2/add_30/n42 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i21 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i21 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i20  (.I0(\u_buton/d2/counter[20] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n38 ), .O(\u_buton/d2/n26 ), .CO(\u_buton/d2/add_30/n40 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i20 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i20 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i19  (.I0(\u_buton/d2/counter[19] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n36 ), .O(\u_buton/d2/n27 ), .CO(\u_buton/d2/add_30/n38 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i19 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i19 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i18  (.I0(\u_buton/d2/counter[18] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n34 ), .O(\u_buton/d2/n28 ), .CO(\u_buton/d2/add_30/n36 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i18 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i18 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i17  (.I0(\u_buton/d2/counter[17] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n32 ), .O(\u_buton/d2/n29 ), .CO(\u_buton/d2/add_30/n34 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i17 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i17 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i16  (.I0(\u_buton/d2/counter[16] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n30 ), .O(\u_buton/d2/n30 ), .CO(\u_buton/d2/add_30/n32 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i16 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i15  (.I0(\u_buton/d2/counter[15] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n28 ), .O(\u_buton/d2/n31 ), .CO(\u_buton/d2/add_30/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i15 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i14  (.I0(\u_buton/d2/counter[14] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n26 ), .O(\u_buton/d2/n32 ), .CO(\u_buton/d2/add_30/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i14 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i13  (.I0(\u_buton/d2/counter[13] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n24 ), .O(\u_buton/d2/n33 ), .CO(\u_buton/d2/add_30/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i13 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i12  (.I0(\u_buton/d2/counter[12] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n22 ), .O(\u_buton/d2/n34 ), .CO(\u_buton/d2/add_30/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i12 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i11  (.I0(\u_buton/d2/counter[11] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n20 ), .O(\u_buton/d2/n35 ), .CO(\u_buton/d2/add_30/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i11 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i10  (.I0(\u_buton/d2/counter[10] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n18 ), .O(\u_buton/d2/n36 ), .CO(\u_buton/d2/add_30/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i10 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i9  (.I0(\u_buton/d2/counter[9] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n16 ), .O(\u_buton/d2/n37 ), .CO(\u_buton/d2/add_30/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i9 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i13  (.I0(1'b0), .I1(1'b1), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n24 ), .O(\u_kumanda/u_map_x/n173 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i13 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i12  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n6 ), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n22 ), .O(\u_kumanda/u_map_x/n174 ), 
            .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i12 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i1  (.I0(\u_secici/gaz[0] ), .I1(\u_secici/direksiyon[0] ), 
            .CI(n2502), .O(\u_secici/u_mixer/sag_ham[0] ), .CO(\u_secici/u_mixer/sub_4/add_2/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i1 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i1 .I1_POLARITY = 1'b0;
    EFX_ADD \u_sol_motor/add_132/i1  (.I0(\u_sol_motor/bekle[1] ), .I1(\u_sol_motor/bekle[0] ), 
            .CI(1'b0), .O(\u_sol_motor/n156 ), .CO(\u_sol_motor/add_132/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i1 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i8  (.I0(\u_buton/d2/counter[8] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n14 ), .O(\u_buton/d2/n38 ), .CO(\u_buton/d2/add_30/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i8 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i7  (.I0(\u_buton/d2/counter[7] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n12 ), .O(\u_buton/d2/n39 ), .CO(\u_buton/d2/add_30/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i7 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i6  (.I0(\u_buton/d2/counter[6] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n10 ), .O(\u_buton/d2/n40 ), .CO(\u_buton/d2/add_30/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i6 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i10  (.I0(\u_kumanda/bekci_sayac[10] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n18 ), .O(\u_kumanda/n202 ), .CO(\u_kumanda/add_38/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i10 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i9  (.I0(\u_kumanda/bekci_sayac[9] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n16 ), .O(\u_kumanda/n203 ), .CO(\u_kumanda/add_38/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i9 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i11  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n7 ), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n20 ), .O(\u_kumanda/u_map_x/n175 ), 
            .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i11 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i4  (.I0(\u_sag_motor/bekle[4] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n6 ), .O(\u_sag_motor/n153 ), .CO(\u_sag_motor/add_132/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i4 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i3  (.I0(\u_sag_motor/bekle[3] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n4 ), .O(\u_sag_motor/n154 ), .CO(\u_sag_motor/add_132/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i3 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i1  (.I0(\u_sag_motor/bekle[1] ), .I1(\u_sag_motor/bekle[0] ), 
            .CI(1'b0), .O(\u_sag_motor/n156 ), .CO(\u_sag_motor/add_132/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i1 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i5  (.I0(\u_buton/d2/counter[5] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n8 ), .O(\u_buton/d2/n41 ), .CO(\u_buton/d2/add_30/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i5 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sag_motor/add_132/i2  (.I0(\u_sag_motor/bekle[2] ), .I1(1'b0), 
            .CI(\u_sag_motor/add_132/n2 ), .O(\u_sag_motor/n155 ), .CO(\u_sag_motor/add_132/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sag_motor/add_132/i2 .I0_POLARITY = 1'b1;
    defparam \u_sag_motor/add_132/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i4  (.I0(\u_buton/d2/counter[4] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n6 ), .O(\u_buton/d2/n42 ), .CO(\u_buton/d2/add_30/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i4 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i16  (.I0(\u_sol_motor/bekle[16] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n30 ), .O(\u_sol_motor/n141 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i16 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i15  (.I0(\u_sol_motor/bekle[15] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n28 ), .O(\u_sol_motor/n142 ), .CO(\u_sol_motor/add_132/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i15 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i14  (.I0(\u_sol_motor/bekle[14] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n26 ), .O(\u_sol_motor/n143 ), .CO(\u_sol_motor/add_132/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i14 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i13  (.I0(\u_sol_motor/bekle[13] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n24 ), .O(\u_sol_motor/n144 ), .CO(\u_sol_motor/add_132/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i13 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i12  (.I0(\u_sol_motor/bekle[12] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n22 ), .O(\u_sol_motor/n145 ), .CO(\u_sol_motor/add_132/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i12 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i11  (.I0(\u_sol_motor/bekle[11] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n20 ), .O(\u_sol_motor/n146 ), .CO(\u_sol_motor/add_132/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i11 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i10  (.I0(\u_sol_motor/bekle[10] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n18 ), .O(\u_sol_motor/n147 ), .CO(\u_sol_motor/add_132/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i10 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i9  (.I0(\u_sol_motor/bekle[9] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n16 ), .O(\u_sol_motor/n148 ), .CO(\u_sol_motor/add_132/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i9 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i8  (.I0(\u_sol_motor/bekle[8] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n14 ), .O(\u_sol_motor/n149 ), .CO(\u_sol_motor/add_132/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i8 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i7  (.I0(\u_sol_motor/bekle[7] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n12 ), .O(\u_sol_motor/n150 ), .CO(\u_sol_motor/add_132/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i7 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i6  (.I0(\u_sol_motor/bekle[6] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n10 ), .O(\u_sol_motor/n151 ), .CO(\u_sol_motor/add_132/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i6 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i5  (.I0(\u_sol_motor/bekle[5] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n8 ), .O(\u_sol_motor/n152 ), .CO(\u_sol_motor/add_132/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i5 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i4  (.I0(\u_sol_motor/bekle[4] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n6 ), .O(\u_sol_motor/n153 ), .CO(\u_sol_motor/add_132/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i4 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i3  (.I0(\u_sol_motor/bekle[3] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n4 ), .O(\u_sol_motor/n154 ), .CO(\u_sol_motor/add_132/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i3 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_sol_motor/add_132/i2  (.I0(\u_sol_motor/bekle[2] ), .I1(1'b0), 
            .CI(\u_sol_motor/add_132/n2 ), .O(\u_sol_motor/n155 ), .CO(\u_sol_motor/add_132/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\motor_pwm.v(59)
    defparam \u_sol_motor/add_132/i2 .I0_POLARITY = 1'b1;
    defparam \u_sol_motor/add_132/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i3  (.I0(\u_buton/d2/counter[3] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n4 ), .O(\u_buton/d2/n43 ), .CO(\u_buton/d2/add_30/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i3 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d2/add_30/i2  (.I0(\u_buton/d2/counter[2] ), .I1(1'b0), 
            .CI(\u_buton/d2/add_30/n2 ), .O(\u_buton/d2/n44 ), .CO(\u_buton/d2/add_30/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d2/add_30/i2 .I0_POLARITY = 1'b1;
    defparam \u_buton/d2/add_30/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i31  (.I0(\u_buton/d1/counter[31] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n60 ), .O(\u_buton/d1/n15 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i31 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i31 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i30  (.I0(\u_buton/d1/counter[30] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n58 ), .O(\u_buton/d1/n16 ), .CO(\u_buton/d1/add_30/n60 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i30 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i30 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i29  (.I0(\u_buton/d1/counter[29] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n56 ), .O(\u_buton/d1/n17 ), .CO(\u_buton/d1/add_30/n58 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i29 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i29 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i28  (.I0(\u_buton/d1/counter[28] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n54 ), .O(\u_buton/d1/n18 ), .CO(\u_buton/d1/add_30/n56 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i28 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i28 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i27  (.I0(\u_buton/d1/counter[27] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n52 ), .O(\u_buton/d1/n19 ), .CO(\u_buton/d1/add_30/n54 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i27 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i27 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i26  (.I0(\u_buton/d1/counter[26] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n50 ), .O(\u_buton/d1/n20 ), .CO(\u_buton/d1/add_30/n52 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i26 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i26 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i25  (.I0(\u_buton/d1/counter[25] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n48 ), .O(\u_buton/d1/n21 ), .CO(\u_buton/d1/add_30/n50 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i25 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i25 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i24  (.I0(\u_buton/d1/counter[24] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n46 ), .O(\u_buton/d1/n22 ), .CO(\u_buton/d1/add_30/n48 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i24 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i24 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i23  (.I0(\u_buton/d1/counter[23] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n44 ), .O(\u_buton/d1/n23 ), .CO(\u_buton/d1/add_30/n46 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i23 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i23 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i22  (.I0(\u_buton/d1/counter[22] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n42 ), .O(\u_buton/d1/n24 ), .CO(\u_buton/d1/add_30/n44 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i22 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i22 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i21  (.I0(\u_buton/d1/counter[21] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n40 ), .O(\u_buton/d1/n25 ), .CO(\u_buton/d1/add_30/n42 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i21 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i21 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i20  (.I0(\u_buton/d1/counter[20] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n38 ), .O(\u_buton/d1/n26 ), .CO(\u_buton/d1/add_30/n40 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i20 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i20 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i14  (.I0(\u_secici/gaz[15] ), .I1(\u_secici/u_mixer/sub_4/n5 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n26 ), .O(\u_secici/u_mixer/sag_ham[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i14 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i13  (.I0(\u_secici/gaz[15] ), .I1(\u_secici/u_mixer/sub_4/n5 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n24 ), .O(\u_secici/u_mixer/sag_ham[12] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i13 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i12  (.I0(\u_secici/gaz[11] ), .I1(\u_secici/u_mixer/sub_4/n7 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n22 ), .O(\u_secici/u_mixer/sag_ham[11] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i12 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i11  (.I0(\u_secici/gaz[10] ), .I1(\u_secici/u_mixer/sub_4/n8 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n20 ), .O(\u_secici/u_mixer/sag_ham[10] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i11 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i10  (.I0(\u_secici/gaz[9] ), .I1(\u_secici/u_mixer/sub_4/n9 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n18 ), .O(\u_secici/u_mixer/sag_ham[9] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i10 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i9  (.I0(\u_secici/gaz[8] ), .I1(\u_secici/u_mixer/sub_4/n10 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n16 ), .O(\u_secici/u_mixer/sag_ham[8] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i9 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i8  (.I0(\u_secici/gaz[7] ), .I1(\u_secici/u_mixer/sub_4/n11 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n14 ), .O(\u_secici/u_mixer/sag_ham[7] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i8 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i7  (.I0(\u_secici/gaz[6] ), .I1(\u_secici/u_mixer/sub_4/n12 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n12 ), .O(\u_secici/u_mixer/sag_ham[6] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i7 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i6  (.I0(\u_secici/gaz[5] ), .I1(\u_secici/u_mixer/sub_4/n13 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n10 ), .O(\u_secici/u_mixer/sag_ham[5] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i6 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i5  (.I0(\u_secici/gaz[4] ), .I1(\u_secici/u_mixer/sub_4/n14 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n8 ), .O(\u_secici/u_mixer/sag_ham[4] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i5 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i4  (.I0(\u_secici/gaz[3] ), .I1(\u_secici/u_mixer/sub_4/n15 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n6 ), .O(\u_secici/u_mixer/sag_ham[3] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i4 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i3  (.I0(\u_secici/gaz[2] ), .I1(\u_secici/u_mixer/sub_4/n16 ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n4 ), .O(\u_secici/u_mixer/sag_ham[2] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i3 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/sub_4/add_2/i2  (.I0(\u_secici/gaz[1] ), .I1(\u_secici/direksiyon[1] ), 
            .CI(\u_secici/u_mixer/sub_4/add_2/n2 ), .O(\u_secici/u_mixer/sag_ham[1] ), 
            .CO(\u_secici/u_mixer/sub_4/add_2/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(21)
    defparam \u_secici/u_mixer/sub_4/add_2/i2 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/sub_4/add_2/i2 .I1_POLARITY = 1'b0;
    EFX_ADD \u_secici/u_mixer/add_3/i14  (.I0(\u_secici/gaz[15] ), .I1(\u_secici/u_mixer/sub_4/n5 ), 
            .CI(\u_secici/u_mixer/add_3/n26 ), .O(\u_secici/u_mixer/sol_ham[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i14 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i14 .I1_POLARITY = 1'b0;
    EFX_ADD \u_secici/u_mixer/add_3/i13  (.I0(\u_secici/gaz[15] ), .I1(\u_secici/u_mixer/sub_4/n5 ), 
            .CI(\u_secici/u_mixer/add_3/n24 ), .O(\u_secici/u_mixer/sol_ham[12] ), 
            .CO(\u_secici/u_mixer/add_3/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i13 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i13 .I1_POLARITY = 1'b0;
    EFX_ADD \u_secici/u_mixer/add_3/i12  (.I0(\u_secici/gaz[11] ), .I1(\u_secici/u_mixer/sub_4/n7 ), 
            .CI(\u_secici/u_mixer/add_3/n22 ), .O(\u_secici/u_mixer/sol_ham[11] ), 
            .CO(\u_secici/u_mixer/add_3/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i12 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i12 .I1_POLARITY = 1'b0;
    EFX_ADD \u_secici/u_mixer/add_3/i11  (.I0(\u_secici/gaz[10] ), .I1(\u_secici/u_mixer/sub_4/n8 ), 
            .CI(\u_secici/u_mixer/add_3/n20 ), .O(\u_secici/u_mixer/sol_ham[10] ), 
            .CO(\u_secici/u_mixer/add_3/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i11 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i11 .I1_POLARITY = 1'b0;
    EFX_ADD \u_secici/u_mixer/add_3/i10  (.I0(\u_secici/gaz[9] ), .I1(\u_secici/u_mixer/sub_4/n9 ), 
            .CI(\u_secici/u_mixer/add_3/n18 ), .O(\u_secici/u_mixer/sol_ham[9] ), 
            .CO(\u_secici/u_mixer/add_3/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i10 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i10 .I1_POLARITY = 1'b0;
    EFX_ADD \u_secici/u_mixer/add_3/i9  (.I0(\u_secici/gaz[8] ), .I1(\u_secici/u_mixer/sub_4/n10 ), 
            .CI(\u_secici/u_mixer/add_3/n16 ), .O(\u_secici/u_mixer/sol_ham[8] ), 
            .CO(\u_secici/u_mixer/add_3/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i9 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i9 .I1_POLARITY = 1'b0;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i10  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n8 ), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n18 ), .O(\u_kumanda/u_map_x/n176 ), 
            .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i10 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/add_3/i8  (.I0(\u_secici/gaz[7] ), .I1(\u_secici/u_mixer/sub_4/n11 ), 
            .CI(\u_secici/u_mixer/add_3/n14 ), .O(\u_secici/u_mixer/sol_ham[7] ), 
            .CO(\u_secici/u_mixer/add_3/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i8 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i8 .I1_POLARITY = 1'b0;
    EFX_ADD \u_secici/u_mixer/add_3/i7  (.I0(\u_secici/gaz[6] ), .I1(\u_secici/u_mixer/sub_4/n12 ), 
            .CI(\u_secici/u_mixer/add_3/n12 ), .O(\u_secici/u_mixer/sol_ham[6] ), 
            .CO(\u_secici/u_mixer/add_3/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i7 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i7 .I1_POLARITY = 1'b0;
    EFX_ADD \u_lamba/add_112/i1  (.I0(\pwm_sayac[1] ), .I1(\pwm_sayac[0] ), 
            .CI(1'b0), .CO(\u_lamba/add_112/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(57)
    defparam \u_lamba/add_112/i1 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_112/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i19  (.I0(\u_buton/d1/counter[19] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n36 ), .O(\u_buton/d1/n27 ), .CO(\u_buton/d1/add_30/n38 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i19 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i19 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/add_3/i6  (.I0(\u_secici/gaz[5] ), .I1(\u_secici/u_mixer/sub_4/n13 ), 
            .CI(\u_secici/u_mixer/add_3/n10 ), .O(\u_secici/u_mixer/sol_ham[5] ), 
            .CO(\u_secici/u_mixer/add_3/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i6 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i6 .I1_POLARITY = 1'b0;
    EFX_ADD \u_secici/u_mixer/add_3/i5  (.I0(\u_secici/gaz[4] ), .I1(\u_secici/u_mixer/sub_4/n14 ), 
            .CI(\u_secici/u_mixer/add_3/n8 ), .O(\u_secici/u_mixer/sol_ham[4] ), 
            .CO(\u_secici/u_mixer/add_3/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i5 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i5 .I1_POLARITY = 1'b0;
    EFX_ADD \u_buton/d1/add_30/i18  (.I0(\u_buton/d1/counter[18] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n34 ), .O(\u_buton/d1/n28 ), .CO(\u_buton/d1/add_30/n36 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i18 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i18 .I1_POLARITY = 1'b1;
    EFX_ADD \u_secici/u_mixer/add_3/i4  (.I0(\u_secici/gaz[3] ), .I1(\u_secici/u_mixer/sub_4/n15 ), 
            .CI(\u_secici/u_mixer/add_3/n6 ), .O(\u_secici/u_mixer/sol_ham[3] ), 
            .CO(\u_secici/u_mixer/add_3/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i4 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i4 .I1_POLARITY = 1'b0;
    EFX_ADD \u_secici/u_mixer/add_3/i3  (.I0(\u_secici/gaz[2] ), .I1(\u_secici/u_mixer/sub_4/n16 ), 
            .CI(\u_secici/u_mixer/add_3/n4 ), .O(\u_secici/u_mixer/sol_ham[2] ), 
            .CO(\u_secici/u_mixer/add_3/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i3 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i3 .I1_POLARITY = 1'b0;
    EFX_ADD \u_secici/u_mixer/add_3/i2  (.I0(\u_secici/gaz[1] ), .I1(\u_secici/direksiyon[1] ), 
            .CI(\u_secici/u_mixer/add_3/n2 ), .O(\u_secici/u_mixer/sol_ham[1] ), 
            .CO(\u_secici/u_mixer/add_3/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\diff_mixer.v(20)
    defparam \u_secici/u_mixer/add_3/i2 .I0_POLARITY = 1'b1;
    defparam \u_secici/u_mixer/add_3/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i13  (.I0(1'b0), .I1(1'b1), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n24 ), .O(\u_kumanda/u_map_y/n173 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i13 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i12  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n6 ), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n22 ), .O(\u_kumanda/u_map_y/n174 ), 
            .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i12 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i11  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n7 ), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n20 ), .O(\u_kumanda/u_map_y/n175 ), 
            .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i11 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i10  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n8 ), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n18 ), .O(\u_kumanda/u_map_y/n176 ), 
            .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i10 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_y/unary_minus_34/add_3/i9  (.I0(1'b0), .I1(\u_kumanda/u_map_y/unary_minus_34/n9 ), 
            .CI(\u_kumanda/u_map_y/unary_minus_34/add_3/n16 ), .O(\u_kumanda/u_map_y/n177 ), 
            .CO(\u_kumanda/u_map_y/unary_minus_34/add_3/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i9 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/unary_minus_34/add_3/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i3  (.I0(\u_buton/d6/counter[3] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n4 ), .O(\u_buton/d6/n43 ), .CO(\u_buton/d6/add_30/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i3 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \add_30/i8  (.I0(\pwm_sayac[8] ), .I1(1'b0), .CI(\add_30/n14 ), 
            .O(n82), .CO(\add_30/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(77)
    defparam \add_30/i8 .I0_POLARITY = 1'b1;
    defparam \add_30/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \add_30/i7  (.I0(\pwm_sayac[7] ), .I1(1'b0), .CI(\add_30/n12 ), 
            .O(n83), .CO(\add_30/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(77)
    defparam \add_30/i7 .I0_POLARITY = 1'b1;
    defparam \add_30/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \add_30/i6  (.I0(\pwm_sayac[6] ), .I1(1'b0), .CI(\add_30/n10 ), 
            .O(n84), .CO(\add_30/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(77)
    defparam \add_30/i6 .I0_POLARITY = 1'b1;
    defparam \add_30/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \add_30/i5  (.I0(\pwm_sayac[5] ), .I1(1'b0), .CI(\add_30/n8 ), 
            .O(n85), .CO(\add_30/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(77)
    defparam \add_30/i5 .I0_POLARITY = 1'b1;
    defparam \add_30/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i17  (.I0(\u_buton/d1/counter[17] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n32 ), .O(\u_buton/d1/n29 ), .CO(\u_buton/d1/add_30/n34 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i17 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i17 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i16  (.I0(\u_buton/d1/counter[16] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n30 ), .O(\u_buton/d1/n30 ), .CO(\u_buton/d1/add_30/n32 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i16 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i15  (.I0(\u_buton/d1/counter[15] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n28 ), .O(\u_buton/d1/n31 ), .CO(\u_buton/d1/add_30/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i15 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i14  (.I0(\u_buton/d1/counter[14] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n26 ), .O(\u_buton/d1/n32 ), .CO(\u_buton/d1/add_30/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i14 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i13  (.I0(\u_buton/d1/counter[13] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n24 ), .O(\u_buton/d1/n33 ), .CO(\u_buton/d1/add_30/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i13 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i12  (.I0(\u_buton/d1/counter[12] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n22 ), .O(\u_buton/d1/n34 ), .CO(\u_buton/d1/add_30/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i12 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i11  (.I0(\u_buton/d1/counter[11] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n20 ), .O(\u_buton/d1/n35 ), .CO(\u_buton/d1/add_30/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i11 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i10  (.I0(\u_buton/d1/counter[10] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n18 ), .O(\u_buton/d1/n36 ), .CO(\u_buton/d1/add_30/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i10 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i9  (.I0(\u_buton/d1/counter[9] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n16 ), .O(\u_buton/d1/n37 ), .CO(\u_buton/d1/add_30/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i9 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i8  (.I0(\u_buton/d1/counter[8] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n14 ), .O(\u_buton/d1/n38 ), .CO(\u_buton/d1/add_30/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i8 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i7  (.I0(\u_buton/d1/counter[7] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n12 ), .O(\u_buton/d1/n39 ), .CO(\u_buton/d1/add_30/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i7 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i6  (.I0(\u_buton/d1/counter[6] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n10 ), .O(\u_buton/d1/n40 ), .CO(\u_buton/d1/add_30/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i6 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i5  (.I0(\u_buton/d1/counter[5] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n8 ), .O(\u_buton/d1/n41 ), .CO(\u_buton/d1/add_30/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i5 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i4  (.I0(\u_buton/d1/counter[4] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n6 ), .O(\u_buton/d1/n42 ), .CO(\u_buton/d1/add_30/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i4 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i3  (.I0(\u_buton/d1/counter[3] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n4 ), .O(\u_buton/d1/n43 ), .CO(\u_buton/d1/add_30/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i3 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \add_30/i4  (.I0(\pwm_sayac[4] ), .I1(1'b0), .CI(\add_30/n6 ), 
            .O(n86), .CO(\add_30/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(77)
    defparam \add_30/i4 .I0_POLARITY = 1'b1;
    defparam \add_30/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \add_30/i3  (.I0(\pwm_sayac[3] ), .I1(1'b0), .CI(\add_30/n4 ), 
            .O(n87), .CO(\add_30/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(77)
    defparam \add_30/i3 .I0_POLARITY = 1'b1;
    defparam \add_30/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \add_30/i2  (.I0(\pwm_sayac[2] ), .I1(1'b0), .CI(\add_30/n2 ), 
            .O(n88), .CO(\add_30/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(77)
    defparam \add_30/i2 .I0_POLARITY = 1'b1;
    defparam \add_30/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i8  (.I0(\u_kumanda/bekci_sayac[8] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n14 ), .O(\u_kumanda/n204 ), .CO(\u_kumanda/add_38/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i8 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i7  (.I0(\u_kumanda/bekci_sayac[7] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n12 ), .O(\u_kumanda/n205 ), .CO(\u_kumanda/add_38/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i7 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i6  (.I0(\u_kumanda/bekci_sayac[6] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n10 ), .O(\u_kumanda/n206 ), .CO(\u_kumanda/add_38/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i6 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i5  (.I0(\u_kumanda/bekci_sayac[5] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n8 ), .O(\u_kumanda/n207 ), .CO(\u_kumanda/add_38/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i5 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i4  (.I0(\u_kumanda/bekci_sayac[4] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n6 ), .O(\u_kumanda/n208 ), .CO(\u_kumanda/add_38/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i4 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i3  (.I0(\u_kumanda/bekci_sayac[3] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n4 ), .O(\u_kumanda/n209 ), .CO(\u_kumanda/add_38/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i3 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/add_38/i2  (.I0(\u_kumanda/bekci_sayac[2] ), .I1(1'b0), 
            .CI(\u_kumanda/add_38/n2 ), .O(\u_kumanda/n210 ), .CO(\u_kumanda/add_38/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\kumanda_alici.v(142)
    defparam \u_kumanda/add_38/i2 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/add_38/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i31  (.I0(\u_buton/d6/counter[31] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n60 ), .O(\u_buton/d6/n15 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i31 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i31 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i30  (.I0(\u_buton/d6/counter[30] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n58 ), .O(\u_buton/d6/n16 ), .CO(\u_buton/d6/add_30/n60 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i30 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i30 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i29  (.I0(\u_buton/d6/counter[29] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n56 ), .O(\u_buton/d6/n17 ), .CO(\u_buton/d6/add_30/n58 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i29 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i29 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i28  (.I0(\u_buton/d6/counter[28] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n54 ), .O(\u_buton/d6/n18 ), .CO(\u_buton/d6/add_30/n56 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i28 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i28 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i27  (.I0(\u_buton/d6/counter[27] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n52 ), .O(\u_buton/d6/n19 ), .CO(\u_buton/d6/add_30/n54 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i27 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i27 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i26  (.I0(\u_buton/d6/counter[26] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n50 ), .O(\u_buton/d6/n20 ), .CO(\u_buton/d6/add_30/n52 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i26 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i26 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i9  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n9 ), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n16 ), .O(\u_kumanda/u_map_x/n177 ), 
            .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i9 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d1/add_30/i2  (.I0(\u_buton/d1/counter[2] ), .I1(1'b0), 
            .CI(\u_buton/d1/add_30/n2 ), .O(\u_buton/d1/n44 ), .CO(\u_buton/d1/add_30/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d1/add_30/i2 .I0_POLARITY = 1'b1;
    defparam \u_buton/d1/add_30/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i25  (.I0(\u_buton/d6/counter[25] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n48 ), .O(\u_buton/d6/n21 ), .CO(\u_buton/d6/add_30/n50 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i25 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i25 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_115/i1  (.I0(\u_lamba/s_1hz[1] ), .I1(\u_lamba/s_1hz[0] ), 
            .CI(1'b0), .O(\u_lamba/n119 ), .CO(\u_lamba/add_115/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(73)
    defparam \u_lamba/add_115/i1 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_115/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_117/i1  (.I0(\u_lamba/s_4hz[1] ), .I1(\u_lamba/s_4hz[0] ), 
            .CI(1'b0), .O(\u_lamba/n143 ), .CO(\u_lamba/add_117/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(76)
    defparam \u_lamba/add_117/i1 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_117/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i24  (.I0(\u_buton/d6/counter[24] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n46 ), .O(\u_buton/d6/n22 ), .CO(\u_buton/d6/add_30/n48 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i24 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i24 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_119/i1  (.I0(\u_lamba/s_15hz[1] ), .I1(\u_lamba/s_15hz[0] ), 
            .CI(1'b0), .O(\u_lamba/n167 ), .CO(\u_lamba/add_119/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(79)
    defparam \u_lamba/add_119/i1 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_119/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/add_55/i1  (.I0(\sol_motor[0] ), .I1(\sag_motor[0] ), 
            .CI(1'b0), .O(\u_lamba/toplam[0] ), .CO(\u_lamba/add_55/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(98)
    defparam \u_lamba/add_55/i1 .I0_POLARITY = 1'b1;
    defparam \u_lamba/add_55/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i23  (.I0(\u_buton/d6/counter[23] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n44 ), .O(\u_buton/d6/n23 ), .CO(\u_buton/d6/add_30/n46 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i23 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i23 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i8  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n10 ), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n14 ), .O(\u_kumanda/u_map_x/n178 ), 
            .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i8 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i22  (.I0(\u_buton/d6/counter[22] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n42 ), .O(\u_buton/d6/n24 ), .CO(\u_buton/d6/add_30/n44 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i22 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i22 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i1  (.I0(\u_lamba/fren_kalan_ms[0] ), .I1(1'b0), 
            .CI(n2503), .CO(\u_lamba/sub_62/add_2/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i1 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i21  (.I0(\u_buton/d6/counter[21] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n40 ), .O(\u_buton/d6/n25 ), .CO(\u_buton/d6/add_30/n42 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i21 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i21 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i15  (.I0(\u_lamba/fren_kalan_ms[14] ), 
            .I1(1'b1), .CI(\u_lamba/sub_62/add_2/n28 ), .O(\u_lamba/n416 ), 
            .CO(\u_lamba/sub_62/add_2/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i15 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_lamba/sub_62/add_2/i16  (.I0(\u_lamba/fren_kalan_ms[15] ), 
            .I1(1'b1), .CI(\u_lamba/sub_62/add_2/n30 ), .O(\u_lamba/n415 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\lamba_kontrol.v(113)
    defparam \u_lamba/sub_62/add_2/i16 .I0_POLARITY = 1'b1;
    defparam \u_lamba/sub_62/add_2/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i20  (.I0(\u_buton/d6/counter[20] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n38 ), .O(\u_buton/d6/n26 ), .CO(\u_buton/d6/add_30/n40 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i20 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i20 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i2  (.I0(\u_buton/d6/counter[2] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n2 ), .O(\u_buton/d6/n44 ), .CO(\u_buton/d6/add_30/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i2 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i31  (.I0(\u_buton/d5/counter[31] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n60 ), .O(\u_buton/d5/n15 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i31 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i31 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i30  (.I0(\u_buton/d5/counter[30] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n58 ), .O(\u_buton/d5/n16 ), .CO(\u_buton/d5/add_30/n60 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i30 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i30 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i29  (.I0(\u_buton/d5/counter[29] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n56 ), .O(\u_buton/d5/n17 ), .CO(\u_buton/d5/add_30/n58 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i29 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i29 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i28  (.I0(\u_buton/d5/counter[28] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n54 ), .O(\u_buton/d5/n18 ), .CO(\u_buton/d5/add_30/n56 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i28 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i28 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i27  (.I0(\u_buton/d5/counter[27] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n52 ), .O(\u_buton/d5/n19 ), .CO(\u_buton/d5/add_30/n54 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i27 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i27 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i26  (.I0(\u_buton/d5/counter[26] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n50 ), .O(\u_buton/d5/n20 ), .CO(\u_buton/d5/add_30/n52 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i26 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i26 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i25  (.I0(\u_buton/d5/counter[25] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n48 ), .O(\u_buton/d5/n21 ), .CO(\u_buton/d5/add_30/n50 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i25 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i25 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i24  (.I0(\u_buton/d5/counter[24] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n46 ), .O(\u_buton/d5/n22 ), .CO(\u_buton/d5/add_30/n48 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i24 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i24 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i23  (.I0(\u_buton/d5/counter[23] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n44 ), .O(\u_buton/d5/n23 ), .CO(\u_buton/d5/add_30/n46 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i23 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i23 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i22  (.I0(\u_buton/d5/counter[22] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n42 ), .O(\u_buton/d5/n24 ), .CO(\u_buton/d5/add_30/n44 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i22 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i22 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i21  (.I0(\u_buton/d5/counter[21] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n40 ), .O(\u_buton/d5/n25 ), .CO(\u_buton/d5/add_30/n42 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i21 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i21 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i20  (.I0(\u_buton/d5/counter[20] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n38 ), .O(\u_buton/d5/n26 ), .CO(\u_buton/d5/add_30/n40 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i20 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i20 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i19  (.I0(\u_buton/d5/counter[19] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n36 ), .O(\u_buton/d5/n27 ), .CO(\u_buton/d5/add_30/n38 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i19 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i19 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i18  (.I0(\u_buton/d5/counter[18] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n34 ), .O(\u_buton/d5/n28 ), .CO(\u_buton/d5/add_30/n36 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i18 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i18 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i17  (.I0(\u_buton/d5/counter[17] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n32 ), .O(\u_buton/d5/n29 ), .CO(\u_buton/d5/add_30/n34 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i17 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i17 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i16  (.I0(\u_buton/d5/counter[16] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n30 ), .O(\u_buton/d5/n30 ), .CO(\u_buton/d5/add_30/n32 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i16 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i15  (.I0(\u_buton/d5/counter[15] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n28 ), .O(\u_buton/d5/n31 ), .CO(\u_buton/d5/add_30/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i15 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i14  (.I0(\u_buton/d5/counter[14] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n26 ), .O(\u_buton/d5/n32 ), .CO(\u_buton/d5/add_30/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i14 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i13  (.I0(\u_buton/d5/counter[13] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n24 ), .O(\u_buton/d5/n33 ), .CO(\u_buton/d5/add_30/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i13 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i12  (.I0(\u_buton/d5/counter[12] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n22 ), .O(\u_buton/d5/n34 ), .CO(\u_buton/d5/add_30/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i12 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i11  (.I0(\u_buton/d5/counter[11] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n20 ), .O(\u_buton/d5/n35 ), .CO(\u_buton/d5/add_30/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i11 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i10  (.I0(\u_buton/d5/counter[10] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n18 ), .O(\u_buton/d5/n36 ), .CO(\u_buton/d5/add_30/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i10 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d5/add_30/i9  (.I0(\u_buton/d5/counter[9] ), .I1(1'b0), 
            .CI(\u_buton/d5/add_30/n16 ), .O(\u_buton/d5/n37 ), .CO(\u_buton/d5/add_30/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d5/add_30/i9 .I0_POLARITY = 1'b1;
    defparam \u_buton/d5/add_30/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \add_30/i1  (.I0(\pwm_sayac[1] ), .I1(\pwm_sayac[0] ), .CI(1'b0), 
            .O(n89), .CO(\add_30/n2 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(77)
    defparam \add_30/i1 .I0_POLARITY = 1'b1;
    defparam \add_30/i1 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i7  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n11 ), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n12 ), .O(\u_kumanda/u_map_x/n179 ), 
            .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i7 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i19  (.I0(\u_buton/d6/counter[19] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n36 ), .O(\u_buton/d6/n27 ), .CO(\u_buton/d6/add_30/n38 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i19 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i19 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i18  (.I0(\u_buton/d6/counter[18] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n34 ), .O(\u_buton/d6/n28 ), .CO(\u_buton/d6/add_30/n36 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i18 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i18 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i17  (.I0(\u_buton/d6/counter[17] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n32 ), .O(\u_buton/d6/n29 ), .CO(\u_buton/d6/add_30/n34 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i17 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i17 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i16  (.I0(\u_buton/d6/counter[16] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n30 ), .O(\u_buton/d6/n30 ), .CO(\u_buton/d6/add_30/n32 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i16 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i15  (.I0(\u_buton/d6/counter[15] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n28 ), .O(\u_buton/d6/n31 ), .CO(\u_buton/d6/add_30/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i15 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i14  (.I0(\u_buton/d6/counter[14] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n26 ), .O(\u_buton/d6/n32 ), .CO(\u_buton/d6/add_30/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i14 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i13  (.I0(\u_buton/d6/counter[13] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n24 ), .O(\u_buton/d6/n33 ), .CO(\u_buton/d6/add_30/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i13 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_buton/d6/add_30/i12  (.I0(\u_buton/d6/counter[12] ), .I1(1'b0), 
            .CI(\u_buton/d6/add_30/n22 ), .O(\u_buton/d6/n34 ), .CO(\u_buton/d6/add_30/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\buton_giris.v(137)
    defparam \u_buton/d6/add_30/i12 .I0_POLARITY = 1'b1;
    defparam \u_buton/d6/add_30/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i6  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n12 ), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n10 ), .O(\u_kumanda/u_map_x/n180 ), 
            .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i6 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i5  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n13 ), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n8 ), .O(\u_kumanda/u_map_x/n181 ), 
            .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i5 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i4  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n14 ), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n6 ), .O(\u_kumanda/u_map_x/n182 ), 
            .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i4 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i3  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n15 ), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n4 ), .O(\u_kumanda/u_map_x/n183 ), 
            .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i3 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_map_x/unary_minus_34/add_3/i2  (.I0(1'b0), .I1(\u_kumanda/u_map_x/unary_minus_34/n16 ), 
            .CI(\u_kumanda/u_map_x/unary_minus_34/add_3/n2 ), .O(\u_kumanda/u_map_x/n184 ), 
            .CO(\u_kumanda/u_map_x/unary_minus_34/add_3/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(27)
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i2 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/unary_minus_34/add_3/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i14  (.I0(\u_kumanda/u_cmd_parser/n19 ), 
            .I1(1'b0), .CI(\u_kumanda/u_cmd_parser/add_10/n26 ), .O(\u_kumanda/u_cmd_parser/n35 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i14 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i13  (.I0(\u_kumanda/u_cmd_parser/n20 ), 
            .I1(1'b0), .CI(\u_kumanda/u_cmd_parser/add_10/n24 ), .O(\u_kumanda/u_cmd_parser/n36 ), 
            .CO(\u_kumanda/u_cmd_parser/add_10/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i13 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i12  (.I0(\u_kumanda/u_cmd_parser/n21 ), 
            .I1(1'b0), .CI(\u_kumanda/u_cmd_parser/add_10/n22 ), .O(\u_kumanda/u_cmd_parser/n37 ), 
            .CO(\u_kumanda/u_cmd_parser/add_10/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i12 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i11  (.I0(\u_kumanda/u_cmd_parser/n22 ), 
            .I1(1'b0), .CI(\u_kumanda/u_cmd_parser/add_10/n20 ), .O(\u_kumanda/u_cmd_parser/n38 ), 
            .CO(\u_kumanda/u_cmd_parser/add_10/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i11 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i10  (.I0(\u_kumanda/u_cmd_parser/n23 ), 
            .I1(1'b0), .CI(\u_kumanda/u_cmd_parser/add_10/n18 ), .O(\u_kumanda/u_cmd_parser/n39 ), 
            .CO(\u_kumanda/u_cmd_parser/add_10/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i10 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i9  (.I0(\u_kumanda/u_cmd_parser/n24 ), 
            .I1(1'b0), .CI(\u_kumanda/u_cmd_parser/add_10/n16 ), .O(\u_kumanda/u_cmd_parser/n40 ), 
            .CO(\u_kumanda/u_cmd_parser/add_10/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i9 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i8  (.I0(\u_kumanda/u_cmd_parser/n25 ), 
            .I1(1'b0), .CI(\u_kumanda/u_cmd_parser/add_10/n14 ), .O(\u_kumanda/u_cmd_parser/n41 ), 
            .CO(\u_kumanda/u_cmd_parser/add_10/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i8 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \u_kumanda/u_cmd_parser/add_10/i7  (.I0(\u_kumanda/u_cmd_parser/n26 ), 
            .I1(1'b0), .CI(\u_kumanda/u_cmd_parser/add_10/n12 ), .O(\u_kumanda/u_cmd_parser/n42 ), 
            .CO(\u_kumanda/u_cmd_parser/add_10/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\cmd_parser.v(42)
    defparam \u_kumanda/u_cmd_parser/add_10/i7 .I0_POLARITY = 1'b1;
    defparam \u_kumanda/u_cmd_parser/add_10/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i20  (.I0(\por_say[20] ), .I1(1'b0), .CI(\add_28/n38 ), 
            .O(n9_2)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i20 .I0_POLARITY = 1'b1;
    defparam \add_28/i20 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i19  (.I0(\por_say[19] ), .I1(1'b0), .CI(\add_28/n36 ), 
            .O(n10_2), .CO(\add_28/n38 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i19 .I0_POLARITY = 1'b1;
    defparam \add_28/i19 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i18  (.I0(\por_say[18] ), .I1(1'b0), .CI(\add_28/n34 ), 
            .O(n11), .CO(\add_28/n36 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i18 .I0_POLARITY = 1'b1;
    defparam \add_28/i18 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i17  (.I0(\por_say[17] ), .I1(1'b0), .CI(\add_28/n32 ), 
            .O(n12), .CO(\add_28/n34 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i17 .I0_POLARITY = 1'b1;
    defparam \add_28/i17 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i16  (.I0(\por_say[16] ), .I1(1'b0), .CI(\add_28/n30 ), 
            .O(n13), .CO(\add_28/n32 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i16 .I0_POLARITY = 1'b1;
    defparam \add_28/i16 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i15  (.I0(\por_say[15] ), .I1(1'b0), .CI(\add_28/n28 ), 
            .O(n14), .CO(\add_28/n30 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i15 .I0_POLARITY = 1'b1;
    defparam \add_28/i15 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i14  (.I0(\por_say[14] ), .I1(1'b0), .CI(\add_28/n26 ), 
            .O(n15), .CO(\add_28/n28 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i14 .I0_POLARITY = 1'b1;
    defparam \add_28/i14 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i13  (.I0(\por_say[13] ), .I1(1'b0), .CI(\add_28/n24 ), 
            .O(n16), .CO(\add_28/n26 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i13 .I0_POLARITY = 1'b1;
    defparam \add_28/i13 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i12  (.I0(\por_say[12] ), .I1(1'b0), .CI(\add_28/n22 ), 
            .O(n17), .CO(\add_28/n24 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i12 .I0_POLARITY = 1'b1;
    defparam \add_28/i12 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i11  (.I0(\por_say[11] ), .I1(1'b0), .CI(\add_28/n20 ), 
            .O(n18), .CO(\add_28/n22 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i11 .I0_POLARITY = 1'b1;
    defparam \add_28/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i10  (.I0(\por_say[10] ), .I1(1'b0), .CI(\add_28/n18 ), 
            .O(n19), .CO(\add_28/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i10 .I0_POLARITY = 1'b1;
    defparam \add_28/i10 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i9  (.I0(\por_say[9] ), .I1(1'b0), .CI(\add_28/n16 ), 
            .O(n20), .CO(\add_28/n18 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i9 .I0_POLARITY = 1'b1;
    defparam \add_28/i9 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i8  (.I0(\por_say[8] ), .I1(1'b0), .CI(\add_28/n14 ), 
            .O(n21), .CO(\add_28/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i8 .I0_POLARITY = 1'b1;
    defparam \add_28/i8 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i7  (.I0(\por_say[7] ), .I1(1'b0), .CI(\add_28/n12 ), 
            .O(n22), .CO(\add_28/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i7 .I0_POLARITY = 1'b1;
    defparam \add_28/i7 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i6  (.I0(\por_say[6] ), .I1(1'b0), .CI(\add_28/n10 ), 
            .O(n23), .CO(\add_28/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i6 .I0_POLARITY = 1'b1;
    defparam \add_28/i6 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i5  (.I0(\por_say[5] ), .I1(1'b0), .CI(\add_28/n8 ), 
            .O(n24), .CO(\add_28/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i5 .I0_POLARITY = 1'b1;
    defparam \add_28/i5 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i4  (.I0(\por_say[4] ), .I1(1'b0), .CI(\add_28/n6 ), 
            .O(n25), .CO(\add_28/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i4 .I0_POLARITY = 1'b1;
    defparam \add_28/i4 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i3  (.I0(\por_say[3] ), .I1(1'b0), .CI(\add_28/n4 ), 
            .O(n26), .CO(\add_28/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i3 .I0_POLARITY = 1'b1;
    defparam \add_28/i3 .I1_POLARITY = 1'b1;
    EFX_ADD \add_28/i2  (.I0(\por_say[2] ), .I1(1'b0), .CI(\add_28/n2 ), 
            .O(n27), .CO(\add_28/n4 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(69)
    defparam \add_28/i2 .I0_POLARITY = 1'b1;
    defparam \add_28/i2 .I1_POLARITY = 1'b1;
    EFX_ADD \add_30/i11  (.I0(\pwm_sayac[11] ), .I1(1'b0), .CI(\add_30/n20 ), 
            .O(n79)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(77)
    defparam \add_30/i11 .I0_POLARITY = 1'b1;
    defparam \add_30/i11 .I1_POLARITY = 1'b1;
    EFX_ADD \add_30/i10  (.I0(\pwm_sayac[10] ), .I1(1'b0), .CI(\add_30/n18 ), 
            .O(n80), .CO(\add_30/n20 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_ADD, I0_POLARITY=1'b1, I1_POLARITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(77)
    defparam \add_30/i10 .I0_POLARITY = 1'b1;
    defparam \add_30/i10 .I1_POLARITY = 1'b1;
    EFX_MULT mult_18 (.CLK(\clk_50~O ), .CEA(1'b0), .RSTA(1'b0), .CEB(1'b0), 
            .RSTB(1'b0), .CEO(1'b1), .RSTO(\por_say[20] ), .A({\sag_hiz[12] , 
            \sag_hiz[12] , \sag_hiz[12] , \sag_hiz[12] , \sag_hiz[12] , 
            \sag_hiz[12] , \sag_hiz[11] , \sag_hiz[10] , \sag_hiz[9] , 
            \sag_hiz[8] , \sag_hiz[7] , \sag_hiz[6] , \sag_hiz[5] , 
            \sag_hiz[4] , \sag_hiz[3] , \u_secici/sag_c[2] , \u_secici/sag_c[1] , 
            \u_secici/sag_c[0] }), .B({9'b000000000, n434, \kademe_carpan[7] , 
            \kademe_carpan[6] , 2'b00, n442, n442, 1'b0, n442}), 
            .O({Open_0, Open_1, Open_2, Open_3, Open_4, Open_5, 
            Open_6, Open_7, Open_8, Open_9, Open_10, Open_11, \sag_motor[15] , 
            \sag_motor[14] , \sag_motor[13] , \sag_motor[12] , \sag_motor[11] , 
            \sag_motor[10] , \sag_motor[9] , \sag_motor[8] , \sag_motor[7] , 
            \sag_motor[6] , \sag_motor[5] , \sag_motor[4] , \sag_motor[3] , 
            \sag_motor[2] , \sag_motor[1] , \sag_motor[0] , Open_12, 
            Open_13, Open_14, Open_15, Open_16, Open_17, Open_18, 
            Open_19})) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_MULT, WIDTH=18, EFX_ATTRIBUTE_INSTANCE__IS_STF_MULT_PRE_SYNTHESIZED=TRUE, A_REG=1'b0, B_REG=1'b0, O_REG=1'b1, CLK_POLARITY=1'b1, CEA_POLARITY=1'b1, RSTA_POLARITY=1'b1, RSTA_SYNC=1'b0, RSTA_VALUE=1'b0, CEB_POLARITY=1'b1, RSTB_POLARITY=1'b1, RSTB_SYNC=1'b0, RSTB_VALUE=1'b0, CEO_POLARITY=1'b1, RSTO_POLARITY=1'b0, RSTO_SYNC=1'b1, RSTO_VALUE=1'b0, SR_SYNC_PRIORITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(168)
    defparam mult_18.WIDTH = 18;
    defparam mult_18.A_REG = 1'b0;
    defparam mult_18.B_REG = 1'b0;
    defparam mult_18.O_REG = 1'b1;
    defparam mult_18.CLK_POLARITY = 1'b1;
    defparam mult_18.CEA_POLARITY = 1'b1;
    defparam mult_18.RSTA_POLARITY = 1'b1;
    defparam mult_18.RSTA_SYNC = 1'b0;
    defparam mult_18.RSTA_VALUE = 1'b0;
    defparam mult_18.CEB_POLARITY = 1'b1;
    defparam mult_18.RSTB_POLARITY = 1'b1;
    defparam mult_18.RSTB_SYNC = 1'b0;
    defparam mult_18.RSTB_VALUE = 1'b0;
    defparam mult_18.CEO_POLARITY = 1'b1;
    defparam mult_18.RSTO_POLARITY = 1'b0;
    defparam mult_18.RSTO_SYNC = 1'b1;
    defparam mult_18.RSTO_VALUE = 1'b0;
    defparam mult_18.SR_SYNC_PRIORITY = 1'b1;
    EFX_MULT mult_17 (.CLK(\clk_50~O ), .CEA(1'b0), .RSTA(1'b0), .CEB(1'b0), 
            .RSTB(1'b0), .CEO(1'b1), .RSTO(\por_say[20] ), .A({\sol_hiz[12] , 
            \sol_hiz[12] , \sol_hiz[12] , \sol_hiz[12] , \sol_hiz[12] , 
            \sol_hiz[12] , \sol_hiz[11] , \sol_hiz[10] , \sol_hiz[9] , 
            \sol_hiz[8] , \sol_hiz[7] , \sol_hiz[6] , \sol_hiz[5] , 
            \sol_hiz[4] , \sol_hiz[3] , \u_secici/sol_c[2] , \u_secici/sol_c[1] , 
            \u_secici/sol_c[0] }), .B({9'b000000000, n434, \kademe_carpan[7] , 
            \kademe_carpan[6] , 2'b00, n442, n442, 1'b0, n442}), 
            .O({Open_20, Open_21, Open_22, Open_23, Open_24, Open_25, 
            Open_26, Open_27, Open_28, Open_29, Open_30, Open_31, 
            \sol_motor[15] , \sol_motor[14] , \sol_motor[13] , \sol_motor[12] , 
            \sol_motor[11] , \sol_motor[10] , \sol_motor[9] , \sol_motor[8] , 
            \sol_motor[7] , \sol_motor[6] , \sol_motor[5] , \sol_motor[4] , 
            \sol_motor[3] , \sol_motor[2] , \sol_motor[1] , \sol_motor[0] , 
            Open_32, Open_33, Open_34, Open_35, Open_36, Open_37, 
            Open_38, Open_39})) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_MULT, WIDTH=18, EFX_ATTRIBUTE_INSTANCE__IS_STF_MULT_PRE_SYNTHESIZED=TRUE, A_REG=1'b0, B_REG=1'b0, O_REG=1'b1, CLK_POLARITY=1'b1, CEA_POLARITY=1'b1, RSTA_POLARITY=1'b1, RSTA_SYNC=1'b0, RSTA_VALUE=1'b0, CEB_POLARITY=1'b1, RSTB_POLARITY=1'b1, RSTB_SYNC=1'b0, RSTB_VALUE=1'b0, CEO_POLARITY=1'b1, RSTO_POLARITY=1'b0, RSTO_SYNC=1'b1, RSTO_VALUE=1'b0, SR_SYNC_PRIORITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\top.v(167)
    defparam mult_17.WIDTH = 18;
    defparam mult_17.A_REG = 1'b0;
    defparam mult_17.B_REG = 1'b0;
    defparam mult_17.O_REG = 1'b1;
    defparam mult_17.CLK_POLARITY = 1'b1;
    defparam mult_17.CEA_POLARITY = 1'b1;
    defparam mult_17.RSTA_POLARITY = 1'b1;
    defparam mult_17.RSTA_SYNC = 1'b0;
    defparam mult_17.RSTA_VALUE = 1'b0;
    defparam mult_17.CEB_POLARITY = 1'b1;
    defparam mult_17.RSTB_POLARITY = 1'b1;
    defparam mult_17.RSTB_SYNC = 1'b0;
    defparam mult_17.RSTB_VALUE = 1'b0;
    defparam mult_17.CEO_POLARITY = 1'b1;
    defparam mult_17.RSTO_POLARITY = 1'b0;
    defparam mult_17.RSTO_SYNC = 1'b1;
    defparam mult_17.RSTO_VALUE = 1'b0;
    defparam mult_17.SR_SYNC_PRIORITY = 1'b1;
    EFX_MULT \u_kumanda/u_map_x/mult_11  (.CLK(1'b0), .CEA(1'b0), .RSTA(1'b0), 
            .CEB(1'b0), .RSTB(1'b0), .CEO(1'b0), .RSTO(1'b0), .A({7'b0000000, 
            \u_kumanda/u_map_x/over[10] , \u_kumanda/u_map_x/over[9] , \u_kumanda/u_map_x/over[8] , 
            \u_kumanda/u_map_x/over[7] , \u_kumanda/u_map_x/over[6] , \u_kumanda/u_map_x/over[5] , 
            \u_kumanda/u_map_x/over[4] , \u_kumanda/u_map_x/over[3] , \u_kumanda/u_map_x/over[2] , 
            \u_kumanda/u_map_x/over[1] , \u_kumanda/u_map_x/over[0] }), 
            .B({14'b00000101011010, \u_kumanda/x_reg[11] , \u_kumanda/u_map_x/n249 , 
            \u_kumanda/u_map_x/n249 , \u_kumanda/x_reg[11] }), .O({Open_40, 
            Open_41, Open_42, Open_43, Open_44, Open_45, Open_46, 
            Open_47, Open_48, Open_49, Open_50, \u_kumanda/u_map_x/scaled[12] , 
            \u_kumanda/u_map_x/scaled[11] , \u_kumanda/u_map_x/scaled[10] , 
            \u_kumanda/u_map_x/scaled[9] , \u_kumanda/u_map_x/scaled[8] , 
            \u_kumanda/u_map_x/scaled[7] , \u_kumanda/u_map_x/scaled[6] , 
            \u_kumanda/u_map_x/scaled[5] , \u_kumanda/u_map_x/scaled[4] , 
            \u_kumanda/u_map_x/scaled[3] , \u_kumanda/u_map_x/scaled[2] , 
            \u_kumanda/u_map_x/scaled[1] , \u_kumanda/u_map_x/scaled[0] , 
            Open_51, Open_52, Open_53, Open_54, Open_55, Open_56, 
            Open_57, Open_58, Open_59, Open_60, Open_61, Open_62})) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_MULT, WIDTH=18, EFX_ATTRIBUTE_INSTANCE__IS_STF_MULT_PRE_SYNTHESIZED=TRUE, A_REG=1'b0, B_REG=1'b0, O_REG=1'b0, CLK_POLARITY=1'b1, CEA_POLARITY=1'b1, RSTA_POLARITY=1'b1, RSTA_SYNC=1'b0, RSTA_VALUE=1'b0, CEB_POLARITY=1'b1, RSTB_POLARITY=1'b1, RSTB_SYNC=1'b0, RSTB_VALUE=1'b0, CEO_POLARITY=1'b1, RSTO_POLARITY=1'b1, RSTO_SYNC=1'b0, RSTO_VALUE=1'b0, SR_SYNC_PRIORITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(23)
    defparam \u_kumanda/u_map_x/mult_11 .WIDTH = 18;
    defparam \u_kumanda/u_map_x/mult_11 .A_REG = 1'b0;
    defparam \u_kumanda/u_map_x/mult_11 .B_REG = 1'b0;
    defparam \u_kumanda/u_map_x/mult_11 .O_REG = 1'b0;
    defparam \u_kumanda/u_map_x/mult_11 .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/mult_11 .CEA_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/mult_11 .RSTA_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/mult_11 .RSTA_SYNC = 1'b0;
    defparam \u_kumanda/u_map_x/mult_11 .RSTA_VALUE = 1'b0;
    defparam \u_kumanda/u_map_x/mult_11 .CEB_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/mult_11 .RSTB_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/mult_11 .RSTB_SYNC = 1'b0;
    defparam \u_kumanda/u_map_x/mult_11 .RSTB_VALUE = 1'b0;
    defparam \u_kumanda/u_map_x/mult_11 .CEO_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/mult_11 .RSTO_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_x/mult_11 .RSTO_SYNC = 1'b0;
    defparam \u_kumanda/u_map_x/mult_11 .RSTO_VALUE = 1'b0;
    defparam \u_kumanda/u_map_x/mult_11 .SR_SYNC_PRIORITY = 1'b1;
    EFX_MULT \u_kumanda/u_map_y/mult_11  (.CLK(1'b0), .CEA(1'b0), .RSTA(1'b0), 
            .CEB(1'b0), .RSTB(1'b0), .CEO(1'b0), .RSTO(1'b0), .A({7'b0000000, 
            \u_kumanda/u_map_y/over[10] , \u_kumanda/u_map_y/over[9] , \u_kumanda/u_map_y/over[8] , 
            \u_kumanda/u_map_y/over[7] , \u_kumanda/u_map_y/over[6] , \u_kumanda/u_map_y/over[5] , 
            \u_kumanda/u_map_y/over[4] , \u_kumanda/u_map_y/over[3] , \u_kumanda/u_map_y/over[2] , 
            \u_kumanda/u_map_y/over[1] , \u_kumanda/u_map_y/over[0] }), 
            .B({14'b00000101011010, \u_kumanda/y_reg[11] , \u_kumanda/u_map_y/n249 , 
            \u_kumanda/u_map_y/n249 , \u_kumanda/y_reg[11] }), .O({Open_63, 
            Open_64, Open_65, Open_66, Open_67, Open_68, Open_69, 
            Open_70, Open_71, Open_72, Open_73, \u_kumanda/u_map_y/scaled[12] , 
            \u_kumanda/u_map_y/scaled[11] , \u_kumanda/u_map_y/scaled[10] , 
            \u_kumanda/u_map_y/scaled[9] , \u_kumanda/u_map_y/scaled[8] , 
            \u_kumanda/u_map_y/scaled[7] , \u_kumanda/u_map_y/scaled[6] , 
            \u_kumanda/u_map_y/scaled[5] , \u_kumanda/u_map_y/scaled[4] , 
            \u_kumanda/u_map_y/scaled[3] , \u_kumanda/u_map_y/scaled[2] , 
            \u_kumanda/u_map_y/scaled[1] , \u_kumanda/u_map_y/scaled[0] , 
            Open_74, Open_75, Open_76, Open_77, Open_78, Open_79, 
            Open_80, Open_81, Open_82, Open_83, Open_84, Open_85})) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_MULT, WIDTH=18, EFX_ATTRIBUTE_INSTANCE__IS_STF_MULT_PRE_SYNTHESIZED=TRUE, A_REG=1'b0, B_REG=1'b0, O_REG=1'b0, CLK_POLARITY=1'b1, CEA_POLARITY=1'b1, RSTA_POLARITY=1'b1, RSTA_SYNC=1'b0, RSTA_VALUE=1'b0, CEB_POLARITY=1'b1, RSTB_POLARITY=1'b1, RSTB_SYNC=1'b0, RSTB_VALUE=1'b0, CEO_POLARITY=1'b1, RSTO_POLARITY=1'b1, RSTO_SYNC=1'b0, RSTO_VALUE=1'b0, SR_SYNC_PRIORITY=1'b1 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\joystick_map.v(23)
    defparam \u_kumanda/u_map_y/mult_11 .WIDTH = 18;
    defparam \u_kumanda/u_map_y/mult_11 .A_REG = 1'b0;
    defparam \u_kumanda/u_map_y/mult_11 .B_REG = 1'b0;
    defparam \u_kumanda/u_map_y/mult_11 .O_REG = 1'b0;
    defparam \u_kumanda/u_map_y/mult_11 .CLK_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/mult_11 .CEA_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/mult_11 .RSTA_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/mult_11 .RSTA_SYNC = 1'b0;
    defparam \u_kumanda/u_map_y/mult_11 .RSTA_VALUE = 1'b0;
    defparam \u_kumanda/u_map_y/mult_11 .CEB_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/mult_11 .RSTB_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/mult_11 .RSTB_SYNC = 1'b0;
    defparam \u_kumanda/u_map_y/mult_11 .RSTB_VALUE = 1'b0;
    defparam \u_kumanda/u_map_y/mult_11 .CEO_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/mult_11 .RSTO_POLARITY = 1'b1;
    defparam \u_kumanda/u_map_y/mult_11 .RSTO_SYNC = 1'b0;
    defparam \u_kumanda/u_map_y/mult_11 .RSTO_VALUE = 1'b0;
    defparam \u_kumanda/u_map_y/mult_11 .SR_SYNC_PRIORITY = 1'b1;
    EFX_LUT4 LUT__5076 (.I0(\pwm_sayac[0] ), .I1(\pwm_sayac[1] ), .O(n2066)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5076.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5077 (.I0(\pwm_sayac[6] ), .I1(\pwm_sayac[7] ), .I2(\pwm_sayac[8] ), 
            .I3(\pwm_sayac[11] ), .O(n2067)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5077.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5078 (.I0(n2065), .I1(n2066), .I2(n2067), .O(n2068)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5078.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5079 (.I0(n2068), .I1(\por_say[20] ), .O(n76)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbbbb */ ;
    defparam LUT__5079.LUTMASK = 16'hbbbb;
    EFX_LUT4 LUT__5080 (.I0(\hiz_kademe[0] ), .I1(\hiz_kademe[1] ), .O(n434)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5080.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5081 (.I0(\hiz_kademe[0] ), .I1(\hiz_kademe[1] ), .O(\kademe_carpan[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6666 */ ;
    defparam LUT__5081.LUTMASK = 16'h6666;
    EFX_LUT4 LUT__5082 (.I0(\hiz_kademe[0] ), .I1(\hiz_kademe[1] ), .O(n442)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5082.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5083 (.I0(\u_buton/d1/counter[21] ), .I1(\u_buton/d1/counter[22] ), 
            .I2(\u_buton/d1/counter[23] ), .I3(\u_buton/d1/counter[16] ), 
            .O(n2069)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5083.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5084 (.I0(\u_buton/d1/counter[20] ), .I1(\u_buton/d1/counter[18] ), 
            .I2(\u_buton/d1/counter[19] ), .I3(\u_buton/d1/counter[17] ), 
            .O(n2070)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4000 */ ;
    defparam LUT__5084.LUTMASK = 16'h4000;
    EFX_LUT4 LUT__5085 (.I0(\u_buton/d1/counter[24] ), .I1(\u_buton/d1/counter[29] ), 
            .I2(\u_buton/d1/counter[30] ), .I3(\u_buton/d1/counter[31] ), 
            .O(n2071)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5085.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5086 (.I0(\u_buton/d1/counter[25] ), .I1(\u_buton/d1/counter[26] ), 
            .I2(\u_buton/d1/counter[27] ), .I3(\u_buton/d1/counter[28] ), 
            .O(n2072)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5086.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5087 (.I0(n2069), .I1(n2070), .I2(n2071), .I3(n2072), 
            .O(n2073)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5087.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5088 (.I0(\u_buton/d1/counter[6] ), .I1(\u_buton/d1/counter[15] ), 
            .I2(\u_buton/d1/counter[4] ), .I3(\u_buton/d1/counter[5] ), 
            .O(n2074)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5088.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5089 (.I0(\u_buton/d1/counter[2] ), .I1(\u_buton/d1/counter[3] ), 
            .I2(\u_buton/d1/counter[0] ), .I3(\u_buton/d1/counter[1] ), 
            .O(n2075)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5089.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5090 (.I0(\u_buton/d1/counter[7] ), .I1(\u_buton/d1/counter[12] ), 
            .I2(\u_buton/d1/counter[13] ), .I3(\u_buton/d1/counter[14] ), 
            .O(n2076)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5090.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5091 (.I0(\u_buton/d1/counter[8] ), .I1(\u_buton/d1/counter[10] ), 
            .I2(\u_buton/d1/counter[11] ), .I3(\u_buton/d1/counter[9] ), 
            .O(n2077)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5091.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5092 (.I0(n2074), .I1(n2075), .I2(n2076), .I3(n2077), 
            .O(n2078)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5092.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5093 (.I0(n2073), .I1(n2078), .O(n2079)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5093.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5094 (.I0(n2079), .I1(\u_buton/d1/s2 ), .I2(\u_buton/d1/kararli ), 
            .I3(\por_say[20] ), .O(\u_buton/d1/n223 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hebff */ ;
    defparam LUT__5094.LUTMASK = 16'hebff;
    EFX_LUT4 LUT__5095 (.I0(\u_buton/hiz_onceki ), .I1(\u_buton/d6/kararli ), 
            .O(\u_buton/n23 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5095.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5106 (.I0(\u_buton/d1/s2 ), .I1(\u_buton/d1/kararli ), 
            .I2(n2079), .O(\u_buton/d1/n222 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5106.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5107 (.I0(\u_buton/d2/counter[21] ), .I1(\u_buton/d2/counter[22] ), 
            .I2(\u_buton/d2/counter[23] ), .I3(\u_buton/d2/counter[16] ), 
            .O(n2089)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5107.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5108 (.I0(\u_buton/d2/counter[20] ), .I1(\u_buton/d2/counter[18] ), 
            .I2(\u_buton/d2/counter[19] ), .I3(\u_buton/d2/counter[17] ), 
            .O(n2090)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4000 */ ;
    defparam LUT__5108.LUTMASK = 16'h4000;
    EFX_LUT4 LUT__5109 (.I0(\u_buton/d2/counter[24] ), .I1(\u_buton/d2/counter[29] ), 
            .I2(\u_buton/d2/counter[30] ), .I3(\u_buton/d2/counter[31] ), 
            .O(n2091)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5109.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5110 (.I0(\u_buton/d2/counter[25] ), .I1(\u_buton/d2/counter[26] ), 
            .I2(\u_buton/d2/counter[27] ), .I3(\u_buton/d2/counter[28] ), 
            .O(n2092)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5110.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5111 (.I0(n2089), .I1(n2090), .I2(n2091), .I3(n2092), 
            .O(n2093)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5111.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5112 (.I0(\u_buton/d2/counter[6] ), .I1(\u_buton/d2/counter[15] ), 
            .I2(\u_buton/d2/counter[4] ), .I3(\u_buton/d2/counter[5] ), 
            .O(n2094)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5112.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5113 (.I0(\u_buton/d2/counter[3] ), .I1(\u_buton/d2/counter[2] ), 
            .I2(\u_buton/d2/counter[0] ), .I3(\u_buton/d2/counter[1] ), 
            .O(n2095)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5113.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5114 (.I0(\u_buton/d2/counter[7] ), .I1(\u_buton/d2/counter[12] ), 
            .I2(\u_buton/d2/counter[13] ), .I3(\u_buton/d2/counter[14] ), 
            .O(n2096)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5114.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5115 (.I0(\u_buton/d2/counter[8] ), .I1(\u_buton/d2/counter[10] ), 
            .I2(\u_buton/d2/counter[11] ), .I3(\u_buton/d2/counter[9] ), 
            .O(n2097)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5115.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5116 (.I0(n2094), .I1(n2095), .I2(n2096), .I3(n2097), 
            .O(n2098)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5116.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5117 (.I0(n2093), .I1(n2098), .O(n2099)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5117.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5118 (.I0(n2099), .I1(\u_buton/d2/s2 ), .I2(\u_buton/d2/kararli ), 
            .I3(\por_say[20] ), .O(\u_buton/d2/n223 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hebff */ ;
    defparam LUT__5118.LUTMASK = 16'hebff;
    EFX_LUT4 LUT__5119 (.I0(\u_buton/d2/s2 ), .I1(\u_buton/d2/kararli ), 
            .I2(n2099), .O(\u_buton/d2/n222 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5119.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5120 (.I0(\u_buton/d3/counter[21] ), .I1(\u_buton/d3/counter[22] ), 
            .I2(\u_buton/d3/counter[23] ), .I3(\u_buton/d3/counter[16] ), 
            .O(n2100)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5120.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5121 (.I0(\u_buton/d3/counter[20] ), .I1(\u_buton/d3/counter[18] ), 
            .I2(\u_buton/d3/counter[19] ), .I3(\u_buton/d3/counter[17] ), 
            .O(n2101)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4000 */ ;
    defparam LUT__5121.LUTMASK = 16'h4000;
    EFX_LUT4 LUT__5122 (.I0(\u_buton/d3/counter[24] ), .I1(\u_buton/d3/counter[29] ), 
            .I2(\u_buton/d3/counter[30] ), .I3(\u_buton/d3/counter[31] ), 
            .O(n2102)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5122.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5123 (.I0(\u_buton/d3/counter[25] ), .I1(\u_buton/d3/counter[26] ), 
            .I2(\u_buton/d3/counter[27] ), .I3(\u_buton/d3/counter[28] ), 
            .O(n2103)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5123.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5124 (.I0(n2100), .I1(n2101), .I2(n2102), .I3(n2103), 
            .O(n2104)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5124.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5125 (.I0(\u_buton/d3/counter[6] ), .I1(\u_buton/d3/counter[15] ), 
            .I2(\u_buton/d3/counter[4] ), .I3(\u_buton/d3/counter[5] ), 
            .O(n2105)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5125.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5126 (.I0(\u_buton/d3/counter[3] ), .I1(\u_buton/d3/counter[2] ), 
            .I2(\u_buton/d3/counter[0] ), .I3(\u_buton/d3/counter[1] ), 
            .O(n2106)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5126.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5127 (.I0(\u_buton/d3/counter[7] ), .I1(\u_buton/d3/counter[12] ), 
            .I2(\u_buton/d3/counter[13] ), .I3(\u_buton/d3/counter[14] ), 
            .O(n2107)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5127.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5128 (.I0(\u_buton/d3/counter[8] ), .I1(\u_buton/d3/counter[10] ), 
            .I2(\u_buton/d3/counter[11] ), .I3(\u_buton/d3/counter[9] ), 
            .O(n2108)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5128.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5129 (.I0(n2105), .I1(n2106), .I2(n2107), .I3(n2108), 
            .O(n2109)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5129.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5130 (.I0(n2104), .I1(n2109), .O(n2110)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5130.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5131 (.I0(n2110), .I1(\u_buton/d3/s2 ), .I2(\u_buton/d3/kararli ), 
            .I3(\por_say[20] ), .O(\u_buton/d3/n223 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hebff */ ;
    defparam LUT__5131.LUTMASK = 16'hebff;
    EFX_LUT4 LUT__5132 (.I0(\u_buton/d3/s2 ), .I1(\u_buton/d3/kararli ), 
            .I2(n2110), .O(\u_buton/d3/n222 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5132.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5133 (.I0(\u_buton/d4/counter[21] ), .I1(\u_buton/d4/counter[22] ), 
            .I2(\u_buton/d4/counter[23] ), .I3(\u_buton/d4/counter[16] ), 
            .O(n2111)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5133.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5134 (.I0(\u_buton/d4/counter[20] ), .I1(\u_buton/d4/counter[18] ), 
            .I2(\u_buton/d4/counter[19] ), .I3(\u_buton/d4/counter[17] ), 
            .O(n2112)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4000 */ ;
    defparam LUT__5134.LUTMASK = 16'h4000;
    EFX_LUT4 LUT__5135 (.I0(\u_buton/d4/counter[24] ), .I1(\u_buton/d4/counter[31] ), 
            .O(n2113)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5135.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5136 (.I0(\u_buton/d4/counter[25] ), .I1(\u_buton/d4/counter[26] ), 
            .I2(\u_buton/d4/counter[27] ), .I3(\u_buton/d4/counter[28] ), 
            .O(n2114)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5136.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5137 (.I0(\u_buton/d4/counter[29] ), .I1(\u_buton/d4/counter[30] ), 
            .I2(n2113), .I3(n2114), .O(n2115)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5137.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5138 (.I0(\u_buton/d4/counter[6] ), .I1(\u_buton/d4/counter[15] ), 
            .I2(\u_buton/d4/counter[4] ), .I3(\u_buton/d4/counter[5] ), 
            .O(n2116)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5138.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5139 (.I0(\u_buton/d4/counter[3] ), .I1(\u_buton/d4/counter[2] ), 
            .I2(\u_buton/d4/counter[0] ), .I3(\u_buton/d4/counter[1] ), 
            .O(n2117)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5139.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5140 (.I0(\u_buton/d4/counter[7] ), .I1(\u_buton/d4/counter[12] ), 
            .I2(\u_buton/d4/counter[13] ), .I3(\u_buton/d4/counter[14] ), 
            .O(n2118)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5140.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5141 (.I0(\u_buton/d4/counter[8] ), .I1(\u_buton/d4/counter[10] ), 
            .I2(\u_buton/d4/counter[11] ), .I3(\u_buton/d4/counter[9] ), 
            .O(n2119)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5141.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5142 (.I0(n2116), .I1(n2117), .I2(n2118), .I3(n2119), 
            .O(n2120)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5142.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5143 (.I0(n2111), .I1(n2112), .I2(n2115), .I3(n2120), 
            .O(n2121)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5143.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5144 (.I0(n2121), .I1(\u_buton/d4/s2 ), .I2(\u_buton/d4/kararli ), 
            .I3(\por_say[20] ), .O(\u_buton/d4/n223 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hebff */ ;
    defparam LUT__5144.LUTMASK = 16'hebff;
    EFX_LUT4 LUT__5145 (.I0(\u_buton/d4/s2 ), .I1(\u_buton/d4/kararli ), 
            .I2(n2121), .O(\u_buton/d4/n222 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5145.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5146 (.I0(\u_buton/d5/counter[21] ), .I1(\u_buton/d5/counter[22] ), 
            .I2(\u_buton/d5/counter[23] ), .I3(\u_buton/d5/counter[16] ), 
            .O(n2122)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5146.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5147 (.I0(\u_buton/d5/counter[20] ), .I1(\u_buton/d5/counter[18] ), 
            .I2(\u_buton/d5/counter[19] ), .I3(\u_buton/d5/counter[17] ), 
            .O(n2123)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4000 */ ;
    defparam LUT__5147.LUTMASK = 16'h4000;
    EFX_LUT4 LUT__5148 (.I0(\u_buton/d5/counter[24] ), .I1(\u_buton/d5/counter[29] ), 
            .I2(\u_buton/d5/counter[30] ), .I3(\u_buton/d5/counter[31] ), 
            .O(n2124)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5148.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5149 (.I0(\u_buton/d5/counter[25] ), .I1(\u_buton/d5/counter[26] ), 
            .I2(\u_buton/d5/counter[27] ), .I3(\u_buton/d5/counter[28] ), 
            .O(n2125)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5149.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5150 (.I0(n2122), .I1(n2123), .I2(n2124), .I3(n2125), 
            .O(n2126)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5150.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5151 (.I0(\u_buton/d5/counter[6] ), .I1(\u_buton/d5/counter[15] ), 
            .I2(\u_buton/d5/counter[4] ), .I3(\u_buton/d5/counter[5] ), 
            .O(n2127)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5151.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5152 (.I0(\u_buton/d5/counter[3] ), .I1(\u_buton/d5/counter[2] ), 
            .I2(\u_buton/d5/counter[0] ), .I3(\u_buton/d5/counter[1] ), 
            .O(n2128)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5152.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5153 (.I0(\u_buton/d5/counter[7] ), .I1(\u_buton/d5/counter[12] ), 
            .I2(\u_buton/d5/counter[13] ), .I3(\u_buton/d5/counter[14] ), 
            .O(n2129)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5153.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5154 (.I0(\u_buton/d5/counter[8] ), .I1(\u_buton/d5/counter[10] ), 
            .I2(\u_buton/d5/counter[11] ), .I3(\u_buton/d5/counter[9] ), 
            .O(n2130)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5154.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5155 (.I0(n2127), .I1(n2128), .I2(n2129), .I3(n2130), 
            .O(n2131)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5155.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5156 (.I0(n2126), .I1(n2131), .O(n2132)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5156.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5157 (.I0(n2132), .I1(\u_buton/d5/s2 ), .I2(buzzer), 
            .I3(\por_say[20] ), .O(\u_buton/d5/n223 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hebff */ ;
    defparam LUT__5157.LUTMASK = 16'hebff;
    EFX_LUT4 LUT__5158 (.I0(\u_buton/d5/s2 ), .I1(buzzer), .I2(n2132), 
            .O(\u_buton/d5/n222 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5158.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5159 (.I0(\u_buton/d6/counter[21] ), .I1(\u_buton/d6/counter[22] ), 
            .I2(\u_buton/d6/counter[23] ), .I3(\u_buton/d6/counter[16] ), 
            .O(n2133)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5159.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5160 (.I0(\u_buton/d6/counter[20] ), .I1(\u_buton/d6/counter[18] ), 
            .I2(\u_buton/d6/counter[19] ), .I3(\u_buton/d6/counter[17] ), 
            .O(n2134)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4000 */ ;
    defparam LUT__5160.LUTMASK = 16'h4000;
    EFX_LUT4 LUT__5161 (.I0(\u_buton/d6/counter[24] ), .I1(\u_buton/d6/counter[29] ), 
            .I2(\u_buton/d6/counter[30] ), .I3(\u_buton/d6/counter[31] ), 
            .O(n2135)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5161.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5162 (.I0(\u_buton/d6/counter[25] ), .I1(\u_buton/d6/counter[26] ), 
            .I2(\u_buton/d6/counter[27] ), .I3(\u_buton/d6/counter[28] ), 
            .O(n2136)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5162.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5163 (.I0(n2133), .I1(n2134), .I2(n2135), .I3(n2136), 
            .O(n2137)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5163.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5164 (.I0(\u_buton/d6/counter[6] ), .I1(\u_buton/d6/counter[15] ), 
            .I2(\u_buton/d6/counter[4] ), .I3(\u_buton/d6/counter[5] ), 
            .O(n2138)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5164.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5165 (.I0(\u_buton/d6/counter[3] ), .I1(\u_buton/d6/counter[2] ), 
            .I2(\u_buton/d6/counter[0] ), .I3(\u_buton/d6/counter[1] ), 
            .O(n2139)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5165.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5166 (.I0(\u_buton/d6/counter[7] ), .I1(\u_buton/d6/counter[12] ), 
            .I2(\u_buton/d6/counter[13] ), .I3(\u_buton/d6/counter[14] ), 
            .O(n2140)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5166.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5167 (.I0(\u_buton/d6/counter[8] ), .I1(\u_buton/d6/counter[10] ), 
            .I2(\u_buton/d6/counter[11] ), .I3(\u_buton/d6/counter[9] ), 
            .O(n2141)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5167.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5168 (.I0(n2138), .I1(n2139), .I2(n2140), .I3(n2141), 
            .O(n2142)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5168.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5169 (.I0(n2137), .I1(n2142), .O(n2143)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5169.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5170 (.I0(n2143), .I1(\u_buton/d6/s2 ), .I2(\u_buton/d6/kararli ), 
            .I3(\por_say[20] ), .O(\u_buton/d6/n223 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hebff */ ;
    defparam LUT__5170.LUTMASK = 16'hebff;
    EFX_LUT4 LUT__5171 (.I0(\u_buton/d6/s2 ), .I1(\u_buton/d6/kararli ), 
            .I2(n2143), .O(\u_buton/d6/n222 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5171.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5173 (.I0(\u_kumanda/cmd_y[0] ), .I1(\u_kumanda/cmd_valid ), 
            .O(\u_kumanda/n92 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5173.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5174 (.I0(\u_kumanda/cmd_valid ), .I1(\por_say[20] ), 
            .O(\u_kumanda/n514 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbbbb */ ;
    defparam LUT__5174.LUTMASK = 16'hbbbb;
    EFX_LUT4 LUT__5175 (.I0(\u_kumanda/n514 ), .I1(baglanti_var), .O(ceg_net35)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5175.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5176 (.I0(\u_kumanda/bekci_sayac[0] ), .I1(\u_kumanda/bekci_sayac[1] ), 
            .I2(\u_kumanda/bekci_sayac[2] ), .I3(\u_kumanda/bekci_sayac[3] ), 
            .O(n2144)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5176.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5177 (.I0(n2144), .I1(\u_kumanda/bekci_sayac[5] ), .I2(\u_kumanda/bekci_sayac[4] ), 
            .I3(\u_kumanda/bekci_sayac[6] ), .O(n2145)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h007f */ ;
    defparam LUT__5177.LUTMASK = 16'h007f;
    EFX_LUT4 LUT__5178 (.I0(\u_kumanda/bekci_sayac[9] ), .I1(\u_kumanda/bekci_sayac[10] ), 
            .I2(\u_kumanda/bekci_sayac[11] ), .I3(\u_kumanda/bekci_sayac[12] ), 
            .O(n2146)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5178.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5179 (.I0(n2145), .I1(\u_kumanda/bekci_sayac[7] ), .I2(\u_kumanda/bekci_sayac[8] ), 
            .I3(n2146), .O(n2147)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbf00 */ ;
    defparam LUT__5179.LUTMASK = 16'hbf00;
    EFX_LUT4 LUT__5180 (.I0(\u_kumanda/bekci_sayac[13] ), .I1(\u_kumanda/bekci_sayac[14] ), 
            .I2(\u_kumanda/bekci_sayac[15] ), .O(n2148)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5180.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5181 (.I0(n2148), .I1(n2147), .I2(\u_kumanda/bekci_sayac[16] ), 
            .I3(\u_kumanda/bekci_sayac[17] ), .O(n2149)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h000d */ ;
    defparam LUT__5181.LUTMASK = 16'h000d;
    EFX_LUT4 LUT__5182 (.I0(\u_kumanda/bekci_sayac[19] ), .I1(\u_kumanda/bekci_sayac[20] ), 
            .O(n2150)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5182.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5183 (.I0(\u_kumanda/bekci_sayac[21] ), .I1(\u_kumanda/bekci_sayac[22] ), 
            .I2(\u_kumanda/bekci_sayac[23] ), .O(n2151)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5183.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5184 (.I0(n2149), .I1(\u_kumanda/bekci_sayac[18] ), .I2(n2150), 
            .I3(n2151), .O(\u_kumanda/n178 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4f00 */ ;
    defparam LUT__5184.LUTMASK = 16'h4f00;
    EFX_LUT4 LUT__5185 (.I0(baglanti_var), .I1(\por_say[20] ), .O(\u_kumanda/n351 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5185.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5186 (.I0(\u_kumanda/n514 ), .I1(\u_kumanda/n178 ), .O(ceg_net36)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5186.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5187 (.I0(\u_kumanda/cmd_x[0] ), .I1(\u_kumanda/cmd_valid ), 
            .O(\u_kumanda/n79 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5187.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5188 (.I0(\u_kumanda/u_uart_rx/cnt[1] ), .I1(\u_kumanda/u_uart_rx/cnt[2] ), 
            .I2(\u_kumanda/u_uart_rx/cnt[7] ), .O(n2152)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5188.LUTMASK = 16'h1010;
    EFX_LUT4 LUT__5189 (.I0(\u_kumanda/u_uart_rx/cnt[4] ), .I1(\u_kumanda/u_uart_rx/cnt[5] ), 
            .O(n2153)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5189.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5190 (.I0(\u_kumanda/u_uart_rx/cnt[3] ), .I1(\u_kumanda/u_uart_rx/cnt[6] ), 
            .I2(\u_kumanda/u_uart_rx/cnt[8] ), .O(n2154)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5190.LUTMASK = 16'h1010;
    EFX_LUT4 LUT__5191 (.I0(\u_kumanda/u_uart_rx/cnt[0] ), .I1(\u_kumanda/u_uart_rx/state[1] ), 
            .O(n2155)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5191.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5192 (.I0(n2152), .I1(n2153), .I2(n2154), .I3(n2155), 
            .O(n2156)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5192.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5193 (.I0(\u_kumanda/u_uart_rx/state[0] ), .I1(\por_say[20] ), 
            .I2(n2156), .O(\u_kumanda/u_uart_rx/n504 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5193.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5194 (.I0(\u_kumanda/u_uart_rx/state[0] ), .I1(\u_kumanda/u_uart_rx/state[1] ), 
            .I2(\u_kumanda/u_uart_rx/sync[1] ), .I3(\por_say[20] ), .O(ceg_net37)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5194.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5195 (.I0(\u_kumanda/u_uart_rx/cnt[5] ), .I1(\u_kumanda/u_uart_rx/cnt[4] ), 
            .I2(\u_kumanda/u_uart_rx/cnt[3] ), .I3(\u_kumanda/u_uart_rx/cnt[6] ), 
            .O(n2157)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4000 */ ;
    defparam LUT__5195.LUTMASK = 16'h4000;
    EFX_LUT4 LUT__5196 (.I0(\u_kumanda/u_uart_rx/cnt[0] ), .I1(\u_kumanda/u_uart_rx/cnt[8] ), 
            .I2(n2152), .I3(n2157), .O(n2158)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5196.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5197 (.I0(n2158), .I1(\u_kumanda/u_uart_rx/state[0] ), 
            .I2(\u_kumanda/u_uart_rx/state[1] ), .O(n2159)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b0b */ ;
    defparam LUT__5197.LUTMASK = 16'h0b0b;
    EFX_LUT4 LUT__5198 (.I0(n2156), .I1(n2159), .O(n2160)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5198.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5199 (.I0(\u_kumanda/u_uart_rx/state[0] ), .I1(\por_say[20] ), 
            .I2(n2156), .O(\u_kumanda/u_uart_rx/n507 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5199.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5200 (.I0(\u_kumanda/u_uart_rx/bitn[0] ), .I1(\u_kumanda/u_uart_rx/bitn[1] ), 
            .I2(\u_kumanda/u_uart_rx/bitn[2] ), .I3(\u_kumanda/u_uart_rx/n507 ), 
            .O(n2161)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7f00 */ ;
    defparam LUT__5200.LUTMASK = 16'h7f00;
    EFX_LUT4 LUT__5201 (.I0(n2160), .I1(ceg_net37), .I2(\por_say[20] ), 
            .I3(n2161), .O(ceg_net98)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hffe0 */ ;
    defparam LUT__5201.LUTMASK = 16'hffe0;
    EFX_LUT4 LUT__5202 (.I0(\u_kumanda/u_uart_rx/cnt[0] ), .I1(n2159), .O(\u_kumanda/u_uart_rx/n168 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5202.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5203 (.I0(\u_kumanda/u_uart_rx/sync[1] ), .I1(\u_kumanda/u_uart_rx/n504 ), 
            .O(\u_kumanda/u_uart_rx/n549 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5203.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5204 (.I0(\u_kumanda/u_uart_rx/bitn[0] ), .I1(\u_kumanda/u_uart_rx/state[1] ), 
            .O(\u_kumanda/u_uart_rx/n195 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5204.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5205 (.I0(\u_kumanda/u_uart_rx/state[1] ), .I1(\u_kumanda/u_uart_rx/state[0] ), 
            .I2(\u_kumanda/u_uart_rx/sync[1] ), .I3(\por_say[20] ), .O(n2162)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4000 */ ;
    defparam LUT__5205.LUTMASK = 16'h4000;
    EFX_LUT4 LUT__5206 (.I0(n2158), .I1(n2162), .I2(n2161), .O(ceg_net69)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf8f8 */ ;
    defparam LUT__5206.LUTMASK = 16'hf8f8;
    EFX_LUT4 LUT__5207 (.I0(\u_kumanda/x_reg[0] ), .I1(\u_kumanda/x_reg[1] ), 
            .I2(\u_kumanda/x_reg[2] ), .O(n2163)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5207.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5208 (.I0(\u_kumanda/x_reg[11] ), .I1(n2163), .O(n2164)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5208.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5209 (.I0(\u_kumanda/x_reg[3] ), .I1(\u_kumanda/x_reg[4] ), 
            .I2(\u_kumanda/x_reg[5] ), .O(n2165)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5209.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5210 (.I0(\u_kumanda/x_reg[3] ), .I1(\u_kumanda/x_reg[4] ), 
            .I2(\u_kumanda/x_reg[5] ), .I3(n2164), .O(n2166)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5210.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5211 (.I0(\u_kumanda/x_reg[6] ), .I1(\u_kumanda/x_reg[7] ), 
            .I2(\u_kumanda/x_reg[11] ), .O(n2167)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7e7e */ ;
    defparam LUT__5211.LUTMASK = 16'h7e7e;
    EFX_LUT4 LUT__5212 (.I0(n2165), .I1(n2164), .I2(n2166), .I3(n2167), 
            .O(n2168)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h000d */ ;
    defparam LUT__5212.LUTMASK = 16'h000d;
    EFX_LUT4 LUT__5213 (.I0(\u_kumanda/x_reg[8] ), .I1(\u_kumanda/x_reg[9] ), 
            .O(n2169)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5213.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5214 (.I0(n2167), .I1(n2165), .I2(n2163), .I3(\u_kumanda/x_reg[11] ), 
            .O(n2170)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00bf */ ;
    defparam LUT__5214.LUTMASK = 16'h00bf;
    EFX_LUT4 LUT__5215 (.I0(\u_kumanda/x_reg[8] ), .I1(\u_kumanda/x_reg[9] ), 
            .I2(n2170), .O(n2171)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5215.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5216 (.I0(n2169), .I1(\u_kumanda/x_reg[11] ), .I2(n2171), 
            .O(n2172)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0707 */ ;
    defparam LUT__5216.LUTMASK = 16'h0707;
    EFX_LUT4 LUT__5217 (.I0(n2168), .I1(n2172), .I2(\u_kumanda/x_reg[10] ), 
            .I3(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/over[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'he00e */ ;
    defparam LUT__5217.LUTMASK = 16'he00e;
    EFX_LUT4 LUT__5218 (.I0(\u_kumanda/x_reg[11] ), .I1(n2169), .I2(n2171), 
            .I3(\u_kumanda/x_reg[10] ), .O(n2173)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0f77 */ ;
    defparam LUT__5218.LUTMASK = 16'h0f77;
    EFX_LUT4 LUT__5219 (.I0(n2168), .I1(n2173), .O(n2174)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5219.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5220 (.I0(\u_kumanda/x_reg[8] ), .I1(n2170), .I2(\u_kumanda/x_reg[11] ), 
            .I3(n2168), .O(n2175)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0f57 */ ;
    defparam LUT__5220.LUTMASK = 16'h0f57;
    EFX_LUT4 LUT__5221 (.I0(n2174), .I1(\u_kumanda/x_reg[9] ), .I2(n2175), 
            .O(\u_kumanda/u_map_x/over[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1414 */ ;
    defparam LUT__5221.LUTMASK = 16'h1414;
    EFX_LUT4 LUT__5222 (.I0(n2173), .I1(n2168), .I2(\u_kumanda/x_reg[8] ), 
            .I3(n2170), .O(\u_kumanda/u_map_x/over[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h2cc2 */ ;
    defparam LUT__5222.LUTMASK = 16'h2cc2;
    EFX_LUT4 LUT__5223 (.I0(\u_kumanda/x_reg[11] ), .I1(n2165), .I2(\u_kumanda/x_reg[6] ), 
            .I3(n2166), .O(n2176)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7770 */ ;
    defparam LUT__5223.LUTMASK = 16'h7770;
    EFX_LUT4 LUT__5224 (.I0(n2174), .I1(\u_kumanda/x_reg[7] ), .I2(n2176), 
            .O(\u_kumanda/u_map_x/over[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1414 */ ;
    defparam LUT__5224.LUTMASK = 16'h1414;
    EFX_LUT4 LUT__5225 (.I0(n2165), .I1(\u_kumanda/x_reg[11] ), .O(n2177)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5225.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5226 (.I0(n2166), .I1(n2177), .I2(n2174), .I3(\u_kumanda/x_reg[6] ), 
            .O(\u_kumanda/u_map_x/over[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h010e */ ;
    defparam LUT__5226.LUTMASK = 16'h010e;
    EFX_LUT4 LUT__5227 (.I0(n2163), .I1(\u_kumanda/x_reg[11] ), .I2(\u_kumanda/x_reg[3] ), 
            .I3(\u_kumanda/x_reg[4] ), .O(n2178)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h233f */ ;
    defparam LUT__5227.LUTMASK = 16'h233f;
    EFX_LUT4 LUT__5228 (.I0(n2174), .I1(\u_kumanda/x_reg[5] ), .I2(n2178), 
            .O(\u_kumanda/u_map_x/over[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1414 */ ;
    defparam LUT__5228.LUTMASK = 16'h1414;
    EFX_LUT4 LUT__5229 (.I0(\u_kumanda/x_reg[11] ), .I1(n2163), .I2(\u_kumanda/x_reg[3] ), 
            .I3(\u_kumanda/x_reg[4] ), .O(n2179)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4fb0 */ ;
    defparam LUT__5229.LUTMASK = 16'h4fb0;
    EFX_LUT4 LUT__5230 (.I0(n2174), .I1(n2179), .O(\u_kumanda/u_map_x/over[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5230.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5231 (.I0(n2174), .I1(n2164), .I2(\u_kumanda/x_reg[3] ), 
            .O(\u_kumanda/u_map_x/over[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4141 */ ;
    defparam LUT__5231.LUTMASK = 16'h4141;
    EFX_LUT4 LUT__5232 (.I0(\u_kumanda/x_reg[0] ), .I1(\u_kumanda/x_reg[1] ), 
            .O(n2180)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5232.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5233 (.I0(\u_kumanda/x_reg[11] ), .I1(n2180), .I2(n2174), 
            .I3(\u_kumanda/x_reg[2] ), .O(\u_kumanda/u_map_x/over[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e01 */ ;
    defparam LUT__5233.LUTMASK = 16'h0e01;
    EFX_LUT4 LUT__5234 (.I0(\u_kumanda/x_reg[11] ), .I1(\u_kumanda/x_reg[0] ), 
            .I2(n2174), .I3(\u_kumanda/x_reg[1] ), .O(\u_kumanda/u_map_x/over[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b04 */ ;
    defparam LUT__5234.LUTMASK = 16'h0b04;
    EFX_LUT4 LUT__5235 (.I0(n2174), .I1(\u_kumanda/x_reg[0] ), .O(\u_kumanda/u_map_x/over[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5235.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5236 (.I0(\u_kumanda/u_uart_rx/sync[1] ), .I1(\u_kumanda/u_uart_rx/state[1] ), 
            .I2(\u_kumanda/u_uart_rx/state[0] ), .O(\u_kumanda/u_uart_rx/n170 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h2c2c */ ;
    defparam LUT__5236.LUTMASK = 16'h2c2c;
    EFX_LUT4 LUT__5237 (.I0(\u_kumanda/u_uart_rx/cnt[0] ), .I1(\u_kumanda/u_uart_rx/cnt[1] ), 
            .I2(n2160), .O(\u_kumanda/u_uart_rx/n167 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5237.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5238 (.I0(\u_kumanda/u_uart_rx/cnt[0] ), .I1(\u_kumanda/u_uart_rx/cnt[1] ), 
            .O(n2181)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5238.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5239 (.I0(n2159), .I1(\u_kumanda/u_uart_rx/cnt[2] ), .I2(n2181), 
            .O(\u_kumanda/u_uart_rx/n166 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1414 */ ;
    defparam LUT__5239.LUTMASK = 16'h1414;
    EFX_LUT4 LUT__5240 (.I0(\u_kumanda/u_uart_rx/cnt[2] ), .I1(n2181), .I2(n2159), 
            .I3(\u_kumanda/u_uart_rx/cnt[3] ), .O(\u_kumanda/u_uart_rx/n165 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0708 */ ;
    defparam LUT__5240.LUTMASK = 16'h0708;
    EFX_LUT4 LUT__5241 (.I0(\u_kumanda/u_uart_rx/cnt[2] ), .I1(\u_kumanda/u_uart_rx/cnt[3] ), 
            .I2(n2181), .O(n2182)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5241.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5242 (.I0(\u_kumanda/u_uart_rx/cnt[4] ), .I1(n2182), .I2(n2160), 
            .O(\u_kumanda/u_uart_rx/n164 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5242.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5243 (.I0(\u_kumanda/u_uart_rx/cnt[4] ), .I1(n2182), .I2(\u_kumanda/u_uart_rx/cnt[5] ), 
            .I3(n2160), .O(\u_kumanda/u_uart_rx/n163 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7800 */ ;
    defparam LUT__5243.LUTMASK = 16'h7800;
    EFX_LUT4 LUT__5244 (.I0(n2153), .I1(n2182), .I2(n2159), .I3(\u_kumanda/u_uart_rx/cnt[6] ), 
            .O(\u_kumanda/u_uart_rx/n162 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0708 */ ;
    defparam LUT__5244.LUTMASK = 16'h0708;
    EFX_LUT4 LUT__5245 (.I0(\u_kumanda/u_uart_rx/cnt[6] ), .I1(n2153), .I2(n2182), 
            .O(n2183)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5245.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5246 (.I0(\u_kumanda/u_uart_rx/cnt[7] ), .I1(n2183), .I2(n2160), 
            .O(\u_kumanda/u_uart_rx/n161 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5246.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5247 (.I0(\u_kumanda/u_uart_rx/cnt[7] ), .I1(n2183), .I2(\u_kumanda/u_uart_rx/cnt[8] ), 
            .I3(n2160), .O(\u_kumanda/u_uart_rx/n160 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7800 */ ;
    defparam LUT__5247.LUTMASK = 16'h7800;
    EFX_LUT4 LUT__5248 (.I0(\u_kumanda/u_uart_rx/bitn[0] ), .I1(\u_kumanda/u_uart_rx/bitn[1] ), 
            .I2(\u_kumanda/u_uart_rx/state[1] ), .O(\u_kumanda/u_uart_rx/n194 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5248.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5249 (.I0(\u_kumanda/u_uart_rx/bitn[0] ), .I1(\u_kumanda/u_uart_rx/bitn[1] ), 
            .I2(\u_kumanda/u_uart_rx/bitn[2] ), .I3(\u_kumanda/u_uart_rx/state[1] ), 
            .O(\u_kumanda/u_uart_rx/n193 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7800 */ ;
    defparam LUT__5249.LUTMASK = 16'h7800;
    EFX_LUT4 LUT__5250 (.I0(\u_kumanda/u_map_y/scaled[5] ), .I1(\u_kumanda/u_map_y/scaled[4] ), 
            .I2(\u_kumanda/u_map_y/scaled[3] ), .I3(\u_kumanda/u_map_y/scaled[2] ), 
            .O(n2184)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5250.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5251 (.I0(\u_kumanda/u_map_y/scaled[8] ), .I1(\u_kumanda/u_map_y/scaled[7] ), 
            .I2(\u_kumanda/u_map_y/scaled[6] ), .O(n2185)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5251.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5252 (.I0(n2185), .I1(n2184), .I2(\u_kumanda/u_map_y/scaled[10] ), 
            .I3(\u_kumanda/u_map_y/scaled[9] ), .O(n2186)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h000d */ ;
    defparam LUT__5252.LUTMASK = 16'h000d;
    EFX_LUT4 LUT__5253 (.I0(n2186), .I1(\u_kumanda/u_map_y/scaled[11] ), 
            .I2(\u_kumanda/u_map_y/scaled[12] ), .O(n2187)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b0b */ ;
    defparam LUT__5253.LUTMASK = 16'h0b0b;
    EFX_LUT4 LUT__5254 (.I0(\u_kumanda/u_map_y/scaled[7] ), .I1(n2187), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5254.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5255 (.I0(\u_kumanda/u_map_x/scaled[5] ), .I1(\u_kumanda/u_map_x/scaled[4] ), 
            .I2(\u_kumanda/u_map_x/scaled[3] ), .I3(\u_kumanda/u_map_x/scaled[2] ), 
            .O(n2188)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5255.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5256 (.I0(\u_kumanda/u_map_x/scaled[8] ), .I1(\u_kumanda/u_map_x/scaled[7] ), 
            .I2(\u_kumanda/u_map_x/scaled[6] ), .O(n2189)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5256.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5257 (.I0(n2189), .I1(n2188), .I2(\u_kumanda/u_map_x/scaled[10] ), 
            .I3(\u_kumanda/u_map_x/scaled[9] ), .O(n2190)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h000d */ ;
    defparam LUT__5257.LUTMASK = 16'h000d;
    EFX_LUT4 LUT__5258 (.I0(n2190), .I1(\u_kumanda/u_map_x/scaled[11] ), 
            .I2(\u_kumanda/u_map_x/scaled[12] ), .O(n2191)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b0b */ ;
    defparam LUT__5258.LUTMASK = 16'h0b0b;
    EFX_LUT4 LUT__5259 (.I0(\u_kumanda/u_map_x/scaled[0] ), .I1(n2191), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n17 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5259.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5260 (.I0(\u_kumanda/rx_data[6] ), .I1(\u_kumanda/rx_data[7] ), 
            .I2(\u_kumanda/rx_data[4] ), .I3(\u_kumanda/rx_data[5] ), .O(n2192)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5260.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5261 (.I0(\u_kumanda/rx_data[2] ), .I1(\u_kumanda/rx_data[1] ), 
            .I2(\u_kumanda/rx_data[3] ), .I3(n2192), .O(n2193)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1f00 */ ;
    defparam LUT__5261.LUTMASK = 16'h1f00;
    EFX_LUT4 LUT__5262 (.I0(\u_kumanda/rx_data[0] ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n254 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5262.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5263 (.I0(\u_kumanda/u_cmd_parser/ndig[0] ), .I1(\u_kumanda/u_cmd_parser/ndig[1] ), 
            .O(n2194)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5263.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5264 (.I0(n2194), .I1(\u_kumanda/u_cmd_parser/ndig[2] ), 
            .I2(n2193), .O(n2195)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7070 */ ;
    defparam LUT__5264.LUTMASK = 16'h7070;
    EFX_LUT4 LUT__5265 (.I0(\u_kumanda/rx_data[4] ), .I1(\u_kumanda/rx_data[6] ), 
            .I2(\u_kumanda/rx_data[7] ), .I3(\u_kumanda/rx_data[3] ), .O(n2196)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5265.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5266 (.I0(\u_kumanda/rx_data[1] ), .I1(\u_kumanda/rx_data[2] ), 
            .I2(n2196), .O(n2197)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5266.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5267 (.I0(\u_kumanda/rx_data[0] ), .I1(\u_kumanda/rx_data[5] ), 
            .I2(n2197), .O(\u_kumanda/u_cmd_parser/n615 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbfbf */ ;
    defparam LUT__5267.LUTMASK = 16'hbfbf;
    EFX_LUT4 LUT__5268 (.I0(\u_kumanda/rx_data[0] ), .I1(\u_kumanda/rx_data[2] ), 
            .I2(\u_kumanda/rx_data[5] ), .I3(\u_kumanda/rx_data[1] ), .O(n2198)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5268.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5269 (.I0(n2196), .I1(n2198), .O(\u_kumanda/u_cmd_parser/equal_23/n15 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5269.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5270 (.I0(\por_say[20] ), .I1(\u_kumanda/u_cmd_parser/equal_23/n15 ), 
            .O(n2199)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5270.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5271 (.I0(n2195), .I1(n2199), .I2(\u_kumanda/u_cmd_parser/n615 ), 
            .I3(\u_kumanda/rx_valid ), .O(ceg_net72)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbf00 */ ;
    defparam LUT__5271.LUTMASK = 16'hbf00;
    EFX_LUT4 LUT__5272 (.I0(\u_kumanda/u_cmd_parser/ndig[0] ), .I1(n2193), 
            .O(\u_kumanda/u_cmd_parser/n258 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5272.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5273 (.I0(n2194), .I1(\u_kumanda/u_cmd_parser/ndig[2] ), 
            .I2(\u_kumanda/u_cmd_parser/acc[12] ), .I3(\u_kumanda/u_cmd_parser/acc[13] ), 
            .O(n2200)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h000d */ ;
    defparam LUT__5273.LUTMASK = 16'h000d;
    EFX_LUT4 LUT__5274 (.I0(\u_kumanda/u_cmd_parser/in_y ), .I1(\u_kumanda/u_cmd_parser/n615 ), 
            .I2(n2200), .O(n2201)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5274.LUTMASK = 16'h1010;
    EFX_LUT4 LUT__5275 (.I0(\u_kumanda/rx_valid ), .I1(n2201), .O(\u_kumanda/u_cmd_parser/n625 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5275.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5276 (.I0(n2201), .I1(n2199), .I2(n2193), .I3(\u_kumanda/rx_valid ), 
            .O(ceg_net74)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf4ff */ ;
    defparam LUT__5276.LUTMASK = 16'hf4ff;
    EFX_LUT4 LUT__5277 (.I0(\u_kumanda/rx_data[5] ), .I1(\u_kumanda/rx_data[0] ), 
            .I2(n2197), .I3(n2195), .O(n2202)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00bf */ ;
    defparam LUT__5277.LUTMASK = 16'h00bf;
    EFX_LUT4 LUT__5278 (.I0(\u_kumanda/rx_err ), .I1(\por_say[20] ), .O(\u_kumanda/u_cmd_parser/n643 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbbbb */ ;
    defparam LUT__5278.LUTMASK = 16'hbbbb;
    EFX_LUT4 LUT__5279 (.I0(n2201), .I1(n2202), .I2(\u_kumanda/u_cmd_parser/n643 ), 
            .I3(\u_kumanda/rx_valid ), .O(ceg_net93)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf400 */ ;
    defparam LUT__5279.LUTMASK = 16'hf400;
    EFX_LUT4 LUT__5280 (.I0(\u_kumanda/u_cmd_parser/in_y ), .I1(\u_kumanda/u_cmd_parser/bad ), 
            .I2(n2200), .O(\u_kumanda/u_cmd_parser/n100 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5280.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5281 (.I0(\u_kumanda/u_cmd_parser/equal_23/n15 ), .I1(\por_say[20] ), 
            .I2(\u_kumanda/rx_valid ), .O(\u_kumanda/u_cmd_parser/n650 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5281.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5282 (.I0(\u_kumanda/u_cmd_parser/n100 ), .I1(\u_kumanda/u_cmd_parser/n650 ), 
            .O(\u_kumanda/u_cmd_parser/n646 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5282.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5283 (.I0(\u_kumanda/u_cmd_parser/n47 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n253 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5283.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5284 (.I0(\u_kumanda/u_cmd_parser/n46 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n252 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5284.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5285 (.I0(\u_kumanda/u_cmd_parser/n45 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n251 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5285.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5286 (.I0(\u_kumanda/u_cmd_parser/n44 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n250 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5286.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5287 (.I0(\u_kumanda/u_cmd_parser/n43 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n249 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5287.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5288 (.I0(\u_kumanda/u_cmd_parser/n42 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n248 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5288.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5289 (.I0(\u_kumanda/u_cmd_parser/n41 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n247 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5289.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5290 (.I0(\u_kumanda/u_cmd_parser/n40 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n246 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5290.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5291 (.I0(\u_kumanda/u_cmd_parser/n39 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n245 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5291.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5292 (.I0(\u_kumanda/u_cmd_parser/n38 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n244 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5292.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5293 (.I0(\u_kumanda/u_cmd_parser/n37 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n243 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5293.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5294 (.I0(\u_kumanda/u_cmd_parser/n36 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n242 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5294.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5295 (.I0(\u_kumanda/u_cmd_parser/n35 ), .I1(n2193), .O(\u_kumanda/u_cmd_parser/n241 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5295.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5296 (.I0(\u_kumanda/u_cmd_parser/ndig[0] ), .I1(\u_kumanda/u_cmd_parser/ndig[1] ), 
            .I2(n2193), .O(\u_kumanda/u_cmd_parser/n257 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5296.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5297 (.I0(\u_kumanda/u_cmd_parser/ndig[0] ), .I1(\u_kumanda/u_cmd_parser/ndig[1] ), 
            .I2(\u_kumanda/u_cmd_parser/ndig[2] ), .I3(n2193), .O(\u_kumanda/u_cmd_parser/n256 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7800 */ ;
    defparam LUT__5297.LUTMASK = 16'h7800;
    EFX_LUT4 LUT__5298 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_y[1] ), 
            .O(\u_kumanda/n91 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5298.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5299 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_y[2] ), 
            .O(\u_kumanda/n90 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5299.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5300 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_y[3] ), 
            .O(\u_kumanda/n89 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5300.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5301 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_y[4] ), 
            .O(\u_kumanda/n88 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5301.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5302 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_y[5] ), 
            .O(\u_kumanda/n87 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5302.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5303 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_y[6] ), 
            .O(\u_kumanda/n86 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5303.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5304 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_y[7] ), 
            .O(\u_kumanda/n85 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5304.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5305 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_y[8] ), 
            .O(\u_kumanda/n84 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5305.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5306 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_y[9] ), 
            .O(\u_kumanda/n83 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5306.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5307 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_y[10] ), 
            .O(\u_kumanda/n82 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5307.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5308 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_y[11] ), 
            .O(\u_kumanda/n81 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5308.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5309 (.I0(\u_kumanda/u_map_y/scaled[6] ), .I1(n2187), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n11 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5309.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5310 (.I0(\u_kumanda/u_map_x/scaled[1] ), .I1(n2191), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5310.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5311 (.I0(\u_kumanda/u_map_x/n184 ), .I1(\u_kumanda/u_map_x/unary_minus_34/n16 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n201 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5311.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5312 (.I0(\u_kumanda/u_map_x/unary_minus_34/n17 ), .I1(\u_kumanda/u_map_x/n185 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n202 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h5c5c */ ;
    defparam LUT__5312.LUTMASK = 16'h5c5c;
    EFX_LUT4 LUT__5313 (.I0(\u_kumanda/u_map_y/scaled[5] ), .I1(n2187), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5313.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5314 (.I0(\u_kumanda/u_map_y/scaled[4] ), .I1(n2187), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n13 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5314.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5315 (.I0(\u_kumanda/u_map_y/scaled[0] ), .I1(n2187), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n17 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5315.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5316 (.I0(\u_kumanda/u_map_x/scaled[2] ), .I1(n2191), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n15 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5316.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5317 (.I0(\u_kumanda/u_map_x/n183 ), .I1(\u_kumanda/u_map_x/unary_minus_34/n15 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n200 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5317.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5318 (.I0(\u_kumanda/u_map_x/scaled[3] ), .I1(n2191), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5318.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5319 (.I0(\u_kumanda/u_map_x/n182 ), .I1(\u_kumanda/u_map_x/unary_minus_34/n14 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n199 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5319.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5320 (.I0(\u_kumanda/u_map_x/scaled[4] ), .I1(n2191), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n13 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5320.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5321 (.I0(\u_kumanda/u_map_x/n181 ), .I1(\u_kumanda/u_map_x/unary_minus_34/n13 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n198 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5321.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5322 (.I0(\u_kumanda/u_map_x/scaled[5] ), .I1(n2191), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5322.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5323 (.I0(\u_kumanda/u_map_x/n180 ), .I1(\u_kumanda/u_map_x/unary_minus_34/n12 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n197 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5323.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5324 (.I0(\u_kumanda/u_map_x/scaled[6] ), .I1(n2191), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n11 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5324.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5325 (.I0(\u_kumanda/u_map_x/n179 ), .I1(\u_kumanda/u_map_x/unary_minus_34/n11 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n196 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5325.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5326 (.I0(\u_kumanda/u_map_x/scaled[7] ), .I1(n2191), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5326.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5327 (.I0(\u_kumanda/u_map_x/n178 ), .I1(\u_kumanda/u_map_x/unary_minus_34/n10 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n195 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5327.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5328 (.I0(\u_kumanda/u_map_x/scaled[8] ), .I1(n2191), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n9 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5328.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5329 (.I0(\u_kumanda/u_map_x/n177 ), .I1(\u_kumanda/u_map_x/unary_minus_34/n9 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n194 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5329.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5330 (.I0(\u_kumanda/u_map_x/scaled[12] ), .I1(\u_kumanda/u_map_x/scaled[11] ), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5330.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5331 (.I0(\u_kumanda/u_map_x/scaled[9] ), .I1(\u_kumanda/u_map_x/unary_minus_34/n6 ), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5331.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5332 (.I0(\u_kumanda/u_map_x/n176 ), .I1(\u_kumanda/u_map_x/unary_minus_34/n8 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n193 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5332.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5333 (.I0(\u_kumanda/u_map_x/scaled[10] ), .I1(n2191), 
            .O(\u_kumanda/u_map_x/unary_minus_34/n7 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5333.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5334 (.I0(\u_kumanda/u_map_x/n175 ), .I1(\u_kumanda/u_map_x/unary_minus_34/n7 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n192 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5334.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5335 (.I0(\u_kumanda/u_map_x/n174 ), .I1(\u_kumanda/u_map_x/unary_minus_34/n6 ), 
            .I2(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n191 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5335.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5336 (.I0(\u_kumanda/x_reg[11] ), .I1(\u_kumanda/u_map_x/n173 ), 
            .O(\u_kumanda/u_map_x/n190 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5336.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5337 (.I0(\u_kumanda/u_map_y/scaled[3] ), .I1(n2187), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5337.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5338 (.I0(\u_kumanda/u_map_y/scaled[2] ), .I1(n2187), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n15 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5338.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5339 (.I0(\u_kumanda/u_map_y/scaled[1] ), .I1(n2187), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5339.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5340 (.I0(\u_kumanda/u_map_y/n184 ), .I1(\u_kumanda/u_map_y/unary_minus_34/n16 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n201 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5340.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5341 (.I0(\u_kumanda/u_map_y/n185 ), .I1(\u_kumanda/u_map_y/unary_minus_34/n17 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n202 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5341.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5342 (.I0(\u_buton/d1/kararli ), .I1(\u_buton/d2/kararli ), 
            .I2(\u_buton/d3/kararli ), .I3(\u_buton/d4/kararli ), .O(buton_basili)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hfffe */ ;
    defparam LUT__5342.LUTMASK = 16'hfffe;
    EFX_LUT4 LUT__5343 (.I0(buton_basili), .I1(baglanti_var), .O(n2203)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5343.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5344 (.I0(\bt_gaz[0] ), .I1(n2203), .O(\u_secici/gaz[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5344.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5345 (.I0(\bt_direksiyon[0] ), .I1(n2203), .O(\u_secici/direksiyon[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5345.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5346 (.I0(\u_kumanda/u_map_y/n183 ), .I1(\u_kumanda/u_map_y/unary_minus_34/n15 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n200 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5346.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5347 (.I0(\u_kumanda/u_map_y/n182 ), .I1(\u_kumanda/u_map_y/unary_minus_34/n14 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n199 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5347.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5348 (.I0(\u_kumanda/u_map_y/n181 ), .I1(\u_kumanda/u_map_y/unary_minus_34/n13 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n198 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5348.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5349 (.I0(\u_kumanda/u_map_y/n180 ), .I1(\u_kumanda/u_map_y/unary_minus_34/n12 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n197 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5349.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5350 (.I0(\u_kumanda/u_map_y/n179 ), .I1(\u_kumanda/u_map_y/unary_minus_34/n11 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n196 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5350.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5351 (.I0(\u_kumanda/u_map_y/unary_minus_34/n10 ), .I1(\u_kumanda/u_map_y/n178 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n195 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h5c5c */ ;
    defparam LUT__5351.LUTMASK = 16'h5c5c;
    EFX_LUT4 LUT__5352 (.I0(\u_kumanda/u_map_y/scaled[8] ), .I1(n2187), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n9 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5352.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5353 (.I0(\u_kumanda/u_map_y/n177 ), .I1(\u_kumanda/u_map_y/unary_minus_34/n9 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n194 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5353.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5354 (.I0(\u_kumanda/u_map_y/scaled[12] ), .I1(\u_kumanda/u_map_y/scaled[11] ), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5354.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5355 (.I0(\u_kumanda/u_map_y/scaled[9] ), .I1(\u_kumanda/u_map_y/unary_minus_34/n6 ), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5355.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5356 (.I0(\u_kumanda/u_map_y/n176 ), .I1(\u_kumanda/u_map_y/unary_minus_34/n8 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n193 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5356.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5357 (.I0(\u_kumanda/u_map_y/scaled[10] ), .I1(n2187), 
            .O(\u_kumanda/u_map_y/unary_minus_34/n7 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5357.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5358 (.I0(\u_kumanda/u_map_y/n175 ), .I1(\u_kumanda/u_map_y/unary_minus_34/n7 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n192 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5358.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5359 (.I0(\u_kumanda/u_map_y/n174 ), .I1(\u_kumanda/u_map_y/unary_minus_34/n6 ), 
            .I2(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n191 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h3a3a */ ;
    defparam LUT__5359.LUTMASK = 16'h3a3a;
    EFX_LUT4 LUT__5360 (.I0(\u_kumanda/y_reg[11] ), .I1(\u_kumanda/u_map_y/n173 ), 
            .O(\u_kumanda/u_map_y/n190 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5360.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5361 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_x[1] ), 
            .O(\u_kumanda/n78 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5361.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5362 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_x[2] ), 
            .O(\u_kumanda/n77 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5362.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5363 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_x[3] ), 
            .O(\u_kumanda/n76 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5363.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5364 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_x[4] ), 
            .O(\u_kumanda/n75 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5364.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5365 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_x[5] ), 
            .O(\u_kumanda/n74 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5365.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5366 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_x[6] ), 
            .O(\u_kumanda/n73 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5366.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5367 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_x[7] ), 
            .O(\u_kumanda/n72 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5367.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5368 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_x[8] ), 
            .O(\u_kumanda/n71 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5368.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5369 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_x[9] ), 
            .O(\u_kumanda/n70 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5369.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5370 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_x[10] ), 
            .O(\u_kumanda/n69 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5370.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5371 (.I0(\u_kumanda/cmd_valid ), .I1(\u_kumanda/cmd_x[11] ), 
            .O(\u_kumanda/n68 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5371.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5372 (.I0(\u_secici/u_mixer/sag_ham[5] ), .I1(\u_secici/u_mixer/sag_ham[4] ), 
            .I2(\u_secici/u_mixer/sag_ham[3] ), .O(n2204)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5372.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5373 (.I0(\u_secici/u_mixer/sag_ham[8] ), .I1(\u_secici/u_mixer/sag_ham[7] ), 
            .I2(\u_secici/u_mixer/sag_ham[6] ), .O(n2205)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5373.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5374 (.I0(\u_secici/u_mixer/sag_ham[10] ), .I1(\u_secici/u_mixer/sag_ham[9] ), 
            .O(n2206)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5374.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5375 (.I0(\u_secici/u_mixer/sag_ham[2] ), .I1(n2204), 
            .I2(n2205), .I3(n2206), .O(n2207)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4f00 */ ;
    defparam LUT__5375.LUTMASK = 16'h4f00;
    EFX_LUT4 LUT__5376 (.I0(n2207), .I1(\u_secici/u_mixer/sag_ham[11] ), 
            .I2(\u_secici/u_mixer/sag_ham[12] ), .I3(\u_secici/u_mixer/sag_ham[13] ), 
            .O(n2208)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00f4 */ ;
    defparam LUT__5376.LUTMASK = 16'h00f4;
    EFX_LUT4 LUT__5377 (.I0(\u_secici/u_mixer/sag_ham[5] ), .I1(\u_secici/u_mixer/sag_ham[4] ), 
            .I2(\u_secici/u_mixer/sag_ham[3] ), .I3(\u_secici/u_mixer/sag_ham[2] ), 
            .O(n2209)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5377.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5378 (.I0(\u_secici/u_mixer/sag_ham[8] ), .I1(\u_secici/u_mixer/sag_ham[7] ), 
            .I2(\u_secici/u_mixer/sag_ham[6] ), .O(n2210)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5378.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5379 (.I0(n2210), .I1(n2209), .I2(\u_secici/u_mixer/sag_ham[10] ), 
            .I3(\u_secici/u_mixer/sag_ham[9] ), .O(n2211)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd000 */ ;
    defparam LUT__5379.LUTMASK = 16'hd000;
    EFX_LUT4 LUT__5380 (.I0(\u_secici/u_mixer/sag_ham[11] ), .I1(n2211), 
            .I2(\u_secici/u_mixer/sag_ham[12] ), .I3(\u_secici/u_mixer/sag_ham[13] ), 
            .O(n2212)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1f00 */ ;
    defparam LUT__5380.LUTMASK = 16'h1f00;
    EFX_LUT4 LUT__5381 (.I0(n2208), .I1(n2212), .O(n2213)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5381.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5382 (.I0(\sag_hiz[0]~FF_brt_4_q ), .I1(\sag_hiz[0]~FF_brt_0_q ), 
            .O(\u_secici/sag_c[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5382.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5383 (.I0(\u_secici/u_mixer/sol_ham[5] ), .I1(\u_secici/u_mixer/sol_ham[4] ), 
            .I2(\u_secici/u_mixer/sol_ham[3] ), .O(n2214)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5383.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5384 (.I0(\u_secici/u_mixer/sol_ham[8] ), .I1(\u_secici/u_mixer/sol_ham[7] ), 
            .I2(\u_secici/u_mixer/sol_ham[6] ), .O(n2215)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5384.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5385 (.I0(\u_secici/u_mixer/sol_ham[10] ), .I1(\u_secici/u_mixer/sol_ham[9] ), 
            .O(n2216)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5385.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5386 (.I0(\u_secici/u_mixer/sol_ham[2] ), .I1(n2214), 
            .I2(n2215), .I3(n2216), .O(n2217)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4f00 */ ;
    defparam LUT__5386.LUTMASK = 16'h4f00;
    EFX_LUT4 LUT__5387 (.I0(n2217), .I1(\u_secici/u_mixer/sol_ham[11] ), 
            .I2(\u_secici/u_mixer/sol_ham[12] ), .I3(\u_secici/u_mixer/sol_ham[13] ), 
            .O(n2218)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00f4 */ ;
    defparam LUT__5387.LUTMASK = 16'h00f4;
    EFX_LUT4 LUT__5388 (.I0(\u_secici/u_mixer/sol_ham[5] ), .I1(\u_secici/u_mixer/sol_ham[4] ), 
            .I2(\u_secici/u_mixer/sol_ham[3] ), .I3(\u_secici/u_mixer/sol_ham[2] ), 
            .O(n2219)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5388.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5389 (.I0(\u_secici/u_mixer/sol_ham[8] ), .I1(\u_secici/u_mixer/sol_ham[7] ), 
            .I2(\u_secici/u_mixer/sol_ham[6] ), .O(n2220)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5389.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5390 (.I0(n2220), .I1(n2219), .I2(\u_secici/u_mixer/sol_ham[10] ), 
            .I3(\u_secici/u_mixer/sol_ham[9] ), .O(n2221)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd000 */ ;
    defparam LUT__5390.LUTMASK = 16'hd000;
    EFX_LUT4 LUT__5391 (.I0(\u_secici/u_mixer/sol_ham[11] ), .I1(n2221), 
            .I2(\u_secici/u_mixer/sol_ham[12] ), .I3(\u_secici/u_mixer/sol_ham[13] ), 
            .O(n2222)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1f00 */ ;
    defparam LUT__5391.LUTMASK = 16'h1f00;
    EFX_LUT4 LUT__5392 (.I0(n2218), .I1(n2222), .O(n2223)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5392.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5393 (.I0(\sol_hiz[1]~FF_brt_8_q ), .I1(\sol_hiz[1]~FF_brt_2_q ), 
            .O(\u_secici/sol_c[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5393.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5394 (.I0(\sol_hiz[0]~FF_brt_7_q ), .I1(\sol_hiz[1]~FF_brt_2_q ), 
            .O(\u_secici/sol_c[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5394.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5395 (.I0(\sag_hiz[1]~FF_brt_5_q ), .I1(\sag_hiz[0]~FF_brt_0_q ), 
            .O(\u_secici/sag_c[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5395.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5396 (.I0(\sag_hiz[2]~FF_brt_6_q ), .I1(\sag_hiz[2]~FF_brt_1_q ), 
            .O(\u_secici/sag_c[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'heeee */ ;
    defparam LUT__5396.LUTMASK = 16'heeee;
    EFX_LUT4 LUT__5397 (.I0(n2212), .I1(\u_secici/u_mixer/sag_ham[3] ), 
            .I2(n2208), .O(\u_secici/sag_c[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e0e */ ;
    defparam LUT__5397.LUTMASK = 16'h0e0e;
    EFX_LUT4 LUT__5398 (.I0(n2212), .I1(\u_secici/u_mixer/sag_ham[4] ), 
            .I2(n2208), .O(\u_secici/sag_c[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e0e */ ;
    defparam LUT__5398.LUTMASK = 16'h0e0e;
    EFX_LUT4 LUT__5399 (.I0(n2212), .I1(\u_secici/u_mixer/sag_ham[5] ), 
            .I2(n2208), .O(\u_secici/sag_c[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e0e */ ;
    defparam LUT__5399.LUTMASK = 16'h0e0e;
    EFX_LUT4 LUT__5400 (.I0(n2212), .I1(\u_secici/u_mixer/sag_ham[6] ), 
            .I2(n2208), .O(\u_secici/sag_c[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf4f4 */ ;
    defparam LUT__5400.LUTMASK = 16'hf4f4;
    EFX_LUT4 LUT__5401 (.I0(n2212), .I1(\u_secici/u_mixer/sag_ham[7] ), 
            .I2(n2208), .O(\u_secici/sag_c[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf4f4 */ ;
    defparam LUT__5401.LUTMASK = 16'hf4f4;
    EFX_LUT4 LUT__5402 (.I0(n2212), .I1(\u_secici/u_mixer/sag_ham[8] ), 
            .I2(n2208), .O(\u_secici/sag_c[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf4f4 */ ;
    defparam LUT__5402.LUTMASK = 16'hf4f4;
    EFX_LUT4 LUT__5403 (.I0(n2212), .I1(\u_secici/u_mixer/sag_ham[9] ), 
            .I2(n2208), .O(\u_secici/sag_c[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e0e */ ;
    defparam LUT__5403.LUTMASK = 16'h0e0e;
    EFX_LUT4 LUT__5404 (.I0(n2212), .I1(\u_secici/u_mixer/sag_ham[10] ), 
            .I2(n2208), .O(\u_secici/sag_c[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e0e */ ;
    defparam LUT__5404.LUTMASK = 16'h0e0e;
    EFX_LUT4 LUT__5405 (.I0(\u_secici/u_mixer/sag_ham[13] ), .I1(\u_secici/u_mixer/sag_ham[12] ), 
            .I2(\u_secici/u_mixer/sag_ham[11] ), .O(\u_secici/sag_c[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd4d4 */ ;
    defparam LUT__5405.LUTMASK = 16'hd4d4;
    EFX_LUT4 LUT__5406 (.I0(buton_basili), .I1(\por_say[20] ), .O(\u_secici/n290 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbbbb */ ;
    defparam LUT__5406.LUTMASK = 16'hbbbb;
    EFX_LUT4 LUT__5407 (.I0(\sol_hiz[2]~FF_brt_9_q ), .I1(\sol_hiz[2]~FF_brt_3_q ), 
            .O(\u_secici/sol_c[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'heeee */ ;
    defparam LUT__5407.LUTMASK = 16'heeee;
    EFX_LUT4 LUT__5408 (.I0(n2222), .I1(\u_secici/u_mixer/sol_ham[3] ), 
            .I2(n2218), .O(\u_secici/sol_c[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e0e */ ;
    defparam LUT__5408.LUTMASK = 16'h0e0e;
    EFX_LUT4 LUT__5409 (.I0(n2222), .I1(\u_secici/u_mixer/sol_ham[4] ), 
            .I2(n2218), .O(\u_secici/sol_c[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e0e */ ;
    defparam LUT__5409.LUTMASK = 16'h0e0e;
    EFX_LUT4 LUT__5410 (.I0(n2222), .I1(\u_secici/u_mixer/sol_ham[5] ), 
            .I2(n2218), .O(\u_secici/sol_c[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e0e */ ;
    defparam LUT__5410.LUTMASK = 16'h0e0e;
    EFX_LUT4 LUT__5411 (.I0(n2222), .I1(\u_secici/u_mixer/sol_ham[6] ), 
            .I2(n2218), .O(\u_secici/sol_c[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf4f4 */ ;
    defparam LUT__5411.LUTMASK = 16'hf4f4;
    EFX_LUT4 LUT__5412 (.I0(n2222), .I1(\u_secici/u_mixer/sol_ham[7] ), 
            .I2(n2218), .O(\u_secici/sol_c[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf4f4 */ ;
    defparam LUT__5412.LUTMASK = 16'hf4f4;
    EFX_LUT4 LUT__5413 (.I0(n2222), .I1(\u_secici/u_mixer/sol_ham[8] ), 
            .I2(n2218), .O(\u_secici/sol_c[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf4f4 */ ;
    defparam LUT__5413.LUTMASK = 16'hf4f4;
    EFX_LUT4 LUT__5414 (.I0(n2222), .I1(\u_secici/u_mixer/sol_ham[9] ), 
            .I2(n2218), .O(\u_secici/sol_c[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e0e */ ;
    defparam LUT__5414.LUTMASK = 16'h0e0e;
    EFX_LUT4 LUT__5415 (.I0(n2222), .I1(\u_secici/u_mixer/sol_ham[10] ), 
            .I2(n2218), .O(\u_secici/sol_c[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e0e */ ;
    defparam LUT__5415.LUTMASK = 16'h0e0e;
    EFX_LUT4 LUT__5416 (.I0(\u_secici/u_mixer/sol_ham[13] ), .I1(\u_secici/u_mixer/sol_ham[12] ), 
            .I2(\u_secici/u_mixer/sol_ham[11] ), .O(\u_secici/sol_c[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd4d4 */ ;
    defparam LUT__5416.LUTMASK = 16'hd4d4;
    EFX_LUT4 LUT__5417 (.I0(\u_sol_motor/yon[1] ), .I1(\u_sol_motor/yon[0] ), 
            .O(n2224)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5417.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5418 (.I0(\u_sol_motor/bekle[0] ), .I1(n2224), .O(\u_sol_motor/n219 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5418.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5419 (.I0(\u_sol_motor/bekle[6] ), .I1(\u_sol_motor/bekle[5] ), 
            .I2(\u_sol_motor/bekle[7] ), .I3(\u_sol_motor/bekle[8] ), .O(n2225)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h001f */ ;
    defparam LUT__5419.LUTMASK = 16'h001f;
    EFX_LUT4 LUT__5420 (.I0(\u_sol_motor/bekle[11] ), .I1(\u_sol_motor/bekle[12] ), 
            .I2(\u_sol_motor/bekle[13] ), .I3(\u_sol_motor/bekle[14] ), 
            .O(n2226)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5420.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5421 (.I0(n2225), .I1(\u_sol_motor/bekle[10] ), .I2(\u_sol_motor/bekle[9] ), 
            .I3(n2226), .O(n2227)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbf00 */ ;
    defparam LUT__5421.LUTMASK = 16'hbf00;
    EFX_LUT4 LUT__5422 (.I0(n2227), .I1(\u_sol_motor/bekle[16] ), .I2(\u_sol_motor/bekle[15] ), 
            .O(n2228)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5422.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5423 (.I0(\sol_motor[3] ), .I1(\sol_motor[4] ), .I2(\sol_motor[5] ), 
            .O(n2229)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5423.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5424 (.I0(\sol_motor[6] ), .I1(\sol_motor[7] ), .O(n2230)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5424.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5425 (.I0(\sol_motor[8] ), .I1(\sol_motor[9] ), .I2(\sol_motor[10] ), 
            .O(n2231)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5425.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5426 (.I0(\sol_motor[11] ), .I1(\sol_motor[12] ), .O(n2232)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5426.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5427 (.I0(n2230), .I1(n2229), .I2(n2231), .I3(n2232), 
            .O(n2233)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd000 */ ;
    defparam LUT__5427.LUTMASK = 16'hd000;
    EFX_LUT4 LUT__5428 (.I0(\sol_motor[13] ), .I1(n2233), .O(n2234)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5428.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5429 (.I0(\sol_motor[0] ), .I1(\sol_motor[1] ), .I2(\sol_motor[2] ), 
            .O(n2235)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5429.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5430 (.I0(\sol_motor[6] ), .I1(\sol_motor[7] ), .I2(n2229), 
            .I3(n2235), .O(n2236)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5430.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5431 (.I0(\sol_motor[8] ), .I1(\sol_motor[9] ), .I2(n2236), 
            .O(n2237)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5431.LUTMASK = 16'h1010;
    EFX_LUT4 LUT__5432 (.I0(\sol_motor[14] ), .I1(\sol_motor[15] ), .I2(n2234), 
            .I3(n2237), .O(n2238)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5432.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5433 (.I0(n2238), .I1(\u_sol_motor/yon[1] ), .I2(\sol_motor[15] ), 
            .I3(\u_sol_motor/yon[0] ), .O(n2239)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hfe3f */ ;
    defparam LUT__5433.LUTMASK = 16'hfe3f;
    EFX_LUT4 LUT__5434 (.I0(\por_say[20] ), .I1(n2224), .I2(n2228), .I3(n2239), 
            .O(ceg_net79)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h80ff */ ;
    defparam LUT__5434.LUTMASK = 16'h80ff;
    EFX_LUT4 LUT__5435 (.I0(n2236), .I1(\sol_motor[8] ), .I2(\sol_motor[15] ), 
            .O(n2240)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd0d0 */ ;
    defparam LUT__5435.LUTMASK = 16'hd0d0;
    EFX_LUT4 LUT__5436 (.I0(\sol_motor[9] ), .I1(\sol_motor[10] ), .I2(n2240), 
            .O(n2241)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7e7e */ ;
    defparam LUT__5436.LUTMASK = 16'h7e7e;
    EFX_LUT4 LUT__5437 (.I0(\sol_motor[0] ), .I1(\sol_motor[1] ), .O(n2242)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5437.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5438 (.I0(\sol_motor[2] ), .I1(n2242), .I2(\sol_motor[15] ), 
            .O(n2243)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb2b2 */ ;
    defparam LUT__5438.LUTMASK = 16'hb2b2;
    EFX_LUT4 LUT__5439 (.I0(\sol_motor[2] ), .I1(\sol_motor[3] ), .I2(\sol_motor[4] ), 
            .I3(\sol_motor[5] ), .O(n2244)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5439.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5440 (.I0(\sol_motor[6] ), .I1(\sol_motor[7] ), .I2(\sol_motor[8] ), 
            .I3(n2244), .O(n2245)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5440.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5441 (.I0(n2230), .I1(\sol_motor[8] ), .I2(n2245), .I3(\sol_motor[15] ), 
            .O(n2246)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0f77 */ ;
    defparam LUT__5441.LUTMASK = 16'h0f77;
    EFX_LUT4 LUT__5442 (.I0(n2243), .I1(n2229), .I2(n2246), .O(n2247)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b0b */ ;
    defparam LUT__5442.LUTMASK = 16'h0b0b;
    EFX_LUT4 LUT__5443 (.I0(\sol_motor[10] ), .I1(n2237), .I2(\sol_motor[15] ), 
            .I3(\sol_motor[11] ), .O(n2248)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4fb0 */ ;
    defparam LUT__5443.LUTMASK = 16'h4fb0;
    EFX_LUT4 LUT__5444 (.I0(\sol_motor[13] ), .I1(\sol_motor[14] ), .I2(\sol_motor[15] ), 
            .I3(\sol_motor[12] ), .O(n2249)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7f01 */ ;
    defparam LUT__5444.LUTMASK = 16'h7f01;
    EFX_LUT4 LUT__5445 (.I0(n2237), .I1(\sol_motor[11] ), .I2(n2249), 
            .I3(\sol_motor[12] ), .O(n2250)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0df0 */ ;
    defparam LUT__5445.LUTMASK = 16'h0df0;
    EFX_LUT4 LUT__5446 (.I0(n2247), .I1(n2241), .I2(n2248), .I3(n2250), 
            .O(n2251)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1f00 */ ;
    defparam LUT__5446.LUTMASK = 16'h1f00;
    EFX_LUT4 LUT__5447 (.I0(\sol_motor[0] ), .I1(n2251), .O(\u_sol_motor/hedef_duty[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5447.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5448 (.I0(\pwm_sayac[6] ), .I1(\pwm_sayac[7] ), .I2(\pwm_sayac[8] ), 
            .I3(\pwm_sayac[11] ), .O(n2252)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5448.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5449 (.I0(\pwm_sayac[0] ), .I1(\pwm_sayac[1] ), .I2(n2065), 
            .I3(n2252), .O(\u_sol_motor/equal_13/n23 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hefff */ ;
    defparam LUT__5449.LUTMASK = 16'hefff;
    EFX_LUT4 LUT__5450 (.I0(\sol_motor[15] ), .I1(n2224), .O(\u_sol_motor/n193 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5450.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5451 (.I0(n2238), .I1(n2068), .I2(n2228), .O(n2253)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5451.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5452 (.I0(n2253), .I1(\por_say[20] ), .I2(n2224), .I3(n2239), 
            .O(ceg_net80)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h40ff */ ;
    defparam LUT__5452.LUTMASK = 16'h40ff;
    EFX_LUT4 LUT__5453 (.I0(\pwm_sayac[1] ), .I1(\pwm_sayac[0] ), .I2(\u_sol_motor/duty[1] ), 
            .I3(\u_sol_motor/duty[0] ), .O(n2254)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8eaf */ ;
    defparam LUT__5453.LUTMASK = 16'h8eaf;
    EFX_LUT4 LUT__5454 (.I0(\pwm_sayac[2] ), .I1(n2254), .I2(\u_sol_motor/duty[2] ), 
            .O(n2255)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7171 */ ;
    defparam LUT__5454.LUTMASK = 16'h7171;
    EFX_LUT4 LUT__5455 (.I0(\pwm_sayac[3] ), .I1(\u_sol_motor/duty[3] ), 
            .I2(n2255), .O(n2256)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd4d4 */ ;
    defparam LUT__5455.LUTMASK = 16'hd4d4;
    EFX_LUT4 LUT__5456 (.I0(\pwm_sayac[4] ), .I1(n2256), .I2(\u_sol_motor/duty[4] ), 
            .O(n2257)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h2b2b */ ;
    defparam LUT__5456.LUTMASK = 16'h2b2b;
    EFX_LUT4 LUT__5457 (.I0(\u_sol_motor/duty[6] ), .I1(\pwm_sayac[6] ), 
            .O(n2258)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5457.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5458 (.I0(\pwm_sayac[5] ), .I1(n2257), .I2(\u_sol_motor/duty[5] ), 
            .I3(n2258), .O(n2259)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0071 */ ;
    defparam LUT__5458.LUTMASK = 16'h0071;
    EFX_LUT4 LUT__5459 (.I0(\pwm_sayac[6] ), .I1(\u_sol_motor/duty[6] ), 
            .O(n2260)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5459.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5460 (.I0(\u_sol_motor/duty[10] ), .I1(\pwm_sayac[10] ), 
            .O(n2261)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5460.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5461 (.I0(\u_sol_motor/duty[8] ), .I1(\pwm_sayac[8] ), 
            .O(n2262)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5461.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5462 (.I0(\u_sol_motor/duty[9] ), .I1(\pwm_sayac[9] ), 
            .I2(n2261), .I3(n2262), .O(n2263)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h000b */ ;
    defparam LUT__5462.LUTMASK = 16'h000b;
    EFX_LUT4 LUT__5463 (.I0(\u_sol_motor/duty[7] ), .I1(\pwm_sayac[7] ), 
            .I2(n2263), .O(n2264)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h9090 */ ;
    defparam LUT__5463.LUTMASK = 16'h9090;
    EFX_LUT4 LUT__5464 (.I0(\u_sol_motor/duty[11] ), .I1(\pwm_sayac[11] ), 
            .I2(\u_sol_motor/yon[0] ), .O(n2265)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb0b0 */ ;
    defparam LUT__5464.LUTMASK = 16'hb0b0;
    EFX_LUT4 LUT__5465 (.I0(n2264), .I1(n2265), .O(n2266)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5465.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5466 (.I0(\pwm_sayac[8] ), .I1(\u_sol_motor/duty[8] ), 
            .I2(\pwm_sayac[7] ), .I3(\u_sol_motor/duty[7] ), .O(n2267)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb0bb */ ;
    defparam LUT__5466.LUTMASK = 16'hb0bb;
    EFX_LUT4 LUT__5467 (.I0(\pwm_sayac[10] ), .I1(\pwm_sayac[9] ), .I2(\u_sol_motor/duty[10] ), 
            .I3(\u_sol_motor/duty[9] ), .O(n2268)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8eaf */ ;
    defparam LUT__5467.LUTMASK = 16'h8eaf;
    EFX_LUT4 LUT__5468 (.I0(\u_sol_motor/duty[11] ), .I1(\pwm_sayac[11] ), 
            .I2(n2268), .O(n2269)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd0d0 */ ;
    defparam LUT__5468.LUTMASK = 16'hd0d0;
    EFX_LUT4 LUT__5469 (.I0(n2267), .I1(n2263), .I2(n2269), .I3(n2265), 
            .O(n2270)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4f00 */ ;
    defparam LUT__5469.LUTMASK = 16'h4f00;
    EFX_LUT4 LUT__5470 (.I0(n2260), .I1(n2259), .I2(n2266), .I3(n2270), 
            .O(\u_sol_motor/n222 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hffe0 */ ;
    defparam LUT__5470.LUTMASK = 16'hffe0;
    EFX_LUT4 LUT__5471 (.I0(\u_sol_motor/duty[11] ), .I1(\pwm_sayac[11] ), 
            .I2(\u_sol_motor/yon[1] ), .O(n2271)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb0b0 */ ;
    defparam LUT__5471.LUTMASK = 16'hb0b0;
    EFX_LUT4 LUT__5472 (.I0(n2264), .I1(n2271), .O(n2272)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5472.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5473 (.I0(n2267), .I1(n2263), .I2(n2269), .I3(n2271), 
            .O(n2273)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4f00 */ ;
    defparam LUT__5473.LUTMASK = 16'h4f00;
    EFX_LUT4 LUT__5474 (.I0(n2260), .I1(n2259), .I2(n2272), .I3(n2273), 
            .O(\u_sol_motor/n225 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hffe0 */ ;
    defparam LUT__5474.LUTMASK = 16'hffe0;
    EFX_LUT4 LUT__5475 (.I0(\sol_motor[15] ), .I1(n2238), .I2(n2224), 
            .O(\u_sol_motor/n194 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5475.LUTMASK = 16'h1010;
    EFX_LUT4 LUT__5476 (.I0(\bt_gaz[12] ), .I1(n2203), .I2(\u_buton/d1/kararli ), 
            .I3(\u_buton/d2/kararli ), .O(\u_secici/gaz[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f88 */ ;
    defparam LUT__5476.LUTMASK = 16'h8f88;
    EFX_LUT4 LUT__5477 (.I0(\bt_direksiyon[12] ), .I1(n2203), .I2(\u_buton/d4/kararli ), 
            .I3(\u_buton/d3/kararli ), .O(\u_secici/u_mixer/sub_4/n5 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7077 */ ;
    defparam LUT__5477.LUTMASK = 16'h7077;
    EFX_LUT4 LUT__5478 (.I0(\bt_gaz[11] ), .I1(n2203), .I2(\u_buton/d2/kararli ), 
            .I3(\u_buton/d1/kararli ), .O(\u_secici/gaz[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f88 */ ;
    defparam LUT__5478.LUTMASK = 16'h8f88;
    EFX_LUT4 LUT__5479 (.I0(\bt_direksiyon[11] ), .I1(n2203), .I2(\u_buton/d4/kararli ), 
            .I3(\u_buton/d3/kararli ), .O(\u_secici/u_mixer/sub_4/n7 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7077 */ ;
    defparam LUT__5479.LUTMASK = 16'h7077;
    EFX_LUT4 LUT__5480 (.I0(\bt_gaz[10] ), .I1(n2203), .I2(\u_buton/d1/kararli ), 
            .I3(\u_buton/d2/kararli ), .O(\u_secici/gaz[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f88 */ ;
    defparam LUT__5480.LUTMASK = 16'h8f88;
    EFX_LUT4 LUT__5481 (.I0(\bt_direksiyon[10] ), .I1(n2203), .I2(\u_buton/d3/kararli ), 
            .I3(\u_buton/d4/kararli ), .O(\u_secici/u_mixer/sub_4/n8 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7077 */ ;
    defparam LUT__5481.LUTMASK = 16'h7077;
    EFX_LUT4 LUT__5482 (.I0(\bt_gaz[9] ), .I1(n2203), .I2(\u_buton/d1/kararli ), 
            .I3(\u_buton/d2/kararli ), .O(\u_secici/gaz[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f88 */ ;
    defparam LUT__5482.LUTMASK = 16'h8f88;
    EFX_LUT4 LUT__5483 (.I0(\bt_direksiyon[9] ), .I1(n2203), .I2(\u_buton/d3/kararli ), 
            .I3(\u_buton/d4/kararli ), .O(\u_secici/u_mixer/sub_4/n9 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7077 */ ;
    defparam LUT__5483.LUTMASK = 16'h7077;
    EFX_LUT4 LUT__5484 (.I0(\bt_gaz[8] ), .I1(n2203), .I2(\u_buton/d2/kararli ), 
            .I3(\u_buton/d1/kararli ), .O(\u_secici/gaz[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f88 */ ;
    defparam LUT__5484.LUTMASK = 16'h8f88;
    EFX_LUT4 LUT__5485 (.I0(\bt_direksiyon[8] ), .I1(n2203), .I2(\u_buton/d4/kararli ), 
            .I3(\u_buton/d3/kararli ), .O(\u_secici/u_mixer/sub_4/n10 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7077 */ ;
    defparam LUT__5485.LUTMASK = 16'h7077;
    EFX_LUT4 LUT__5486 (.I0(\bt_gaz[7] ), .I1(n2203), .I2(\u_buton/d2/kararli ), 
            .I3(\u_buton/d1/kararli ), .O(\u_secici/gaz[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f88 */ ;
    defparam LUT__5486.LUTMASK = 16'h8f88;
    EFX_LUT4 LUT__5487 (.I0(\bt_direksiyon[7] ), .I1(n2203), .I2(\u_buton/d3/kararli ), 
            .I3(\u_buton/d4/kararli ), .O(\u_secici/u_mixer/sub_4/n11 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7077 */ ;
    defparam LUT__5487.LUTMASK = 16'h7077;
    EFX_LUT4 LUT__5488 (.I0(\bt_gaz[6] ), .I1(n2203), .I2(\u_buton/d2/kararli ), 
            .I3(\u_buton/d1/kararli ), .O(\u_secici/gaz[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f88 */ ;
    defparam LUT__5488.LUTMASK = 16'h8f88;
    EFX_LUT4 LUT__5489 (.I0(\bt_direksiyon[6] ), .I1(n2203), .I2(\u_buton/d4/kararli ), 
            .I3(\u_buton/d3/kararli ), .O(\u_secici/u_mixer/sub_4/n12 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7077 */ ;
    defparam LUT__5489.LUTMASK = 16'h7077;
    EFX_LUT4 LUT__5490 (.I0(\bt_gaz[5] ), .I1(n2203), .I2(\u_buton/d1/kararli ), 
            .I3(\u_buton/d2/kararli ), .O(\u_secici/gaz[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f88 */ ;
    defparam LUT__5490.LUTMASK = 16'h8f88;
    EFX_LUT4 LUT__5491 (.I0(\bt_direksiyon[5] ), .I1(n2203), .I2(\u_buton/d3/kararli ), 
            .I3(\u_buton/d4/kararli ), .O(\u_secici/u_mixer/sub_4/n13 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7077 */ ;
    defparam LUT__5491.LUTMASK = 16'h7077;
    EFX_LUT4 LUT__5492 (.I0(\bt_gaz[4] ), .I1(n2203), .I2(\u_buton/d1/kararli ), 
            .I3(\u_buton/d2/kararli ), .O(\u_secici/gaz[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f88 */ ;
    defparam LUT__5492.LUTMASK = 16'h8f88;
    EFX_LUT4 LUT__5493 (.I0(\bt_direksiyon[4] ), .I1(n2203), .I2(\u_buton/d4/kararli ), 
            .I3(\u_buton/d3/kararli ), .O(\u_secici/u_mixer/sub_4/n14 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7077 */ ;
    defparam LUT__5493.LUTMASK = 16'h7077;
    EFX_LUT4 LUT__5494 (.I0(\bt_gaz[3] ), .I1(n2203), .I2(\u_buton/d1/kararli ), 
            .I3(\u_buton/d2/kararli ), .O(\u_secici/gaz[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f88 */ ;
    defparam LUT__5494.LUTMASK = 16'h8f88;
    EFX_LUT4 LUT__5495 (.I0(\bt_direksiyon[3] ), .I1(n2203), .I2(\u_buton/d4/kararli ), 
            .I3(\u_buton/d3/kararli ), .O(\u_secici/u_mixer/sub_4/n15 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7077 */ ;
    defparam LUT__5495.LUTMASK = 16'h7077;
    EFX_LUT4 LUT__5496 (.I0(\bt_gaz[2] ), .I1(n2203), .I2(\u_buton/d1/kararli ), 
            .I3(\u_buton/d2/kararli ), .O(\u_secici/gaz[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8ff8 */ ;
    defparam LUT__5496.LUTMASK = 16'h8ff8;
    EFX_LUT4 LUT__5497 (.I0(\bt_direksiyon[2] ), .I1(n2203), .I2(\u_buton/d3/kararli ), 
            .I3(\u_buton/d4/kararli ), .O(\u_secici/u_mixer/sub_4/n16 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7007 */ ;
    defparam LUT__5497.LUTMASK = 16'h7007;
    EFX_LUT4 LUT__5498 (.I0(\bt_gaz[1] ), .I1(n2203), .O(\u_secici/gaz[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5498.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5499 (.I0(\bt_direksiyon[1] ), .I1(n2203), .O(\u_secici/direksiyon[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5499.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5500 (.I0(\u_sol_motor/n156 ), .I1(n2224), .O(\u_sol_motor/n218 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5500.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5501 (.I0(\u_sol_motor/n155 ), .I1(n2224), .O(\u_sol_motor/n217 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5501.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5502 (.I0(\u_sol_motor/n154 ), .I1(n2224), .O(\u_sol_motor/n216 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5502.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5503 (.I0(\u_sol_motor/n153 ), .I1(n2224), .O(\u_sol_motor/n215 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5503.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5504 (.I0(\u_sol_motor/n152 ), .I1(n2224), .O(\u_sol_motor/n214 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5504.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5505 (.I0(\u_sol_motor/n151 ), .I1(n2224), .O(\u_sol_motor/n213 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5505.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5506 (.I0(\u_sol_motor/n150 ), .I1(n2224), .O(\u_sol_motor/n212 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5506.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5507 (.I0(\u_sol_motor/n149 ), .I1(n2224), .O(\u_sol_motor/n211 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5507.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5508 (.I0(\u_sol_motor/n148 ), .I1(n2224), .O(\u_sol_motor/n210 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5508.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5509 (.I0(\u_sol_motor/n147 ), .I1(n2224), .O(\u_sol_motor/n209 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5509.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5510 (.I0(\u_sol_motor/n146 ), .I1(n2224), .O(\u_sol_motor/n208 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5510.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5511 (.I0(\u_sol_motor/n145 ), .I1(n2224), .O(\u_sol_motor/n207 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5511.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5512 (.I0(\u_sol_motor/n144 ), .I1(n2224), .O(\u_sol_motor/n206 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5512.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5513 (.I0(\u_sol_motor/n143 ), .I1(n2224), .O(\u_sol_motor/n205 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5513.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5514 (.I0(\u_sol_motor/n142 ), .I1(n2224), .O(\u_sol_motor/n204 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5514.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5515 (.I0(\u_sol_motor/n141 ), .I1(n2224), .O(\u_sol_motor/n203 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5515.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5516 (.I0(\sol_motor[0] ), .I1(\sol_motor[15] ), .I2(\sol_motor[1] ), 
            .I3(n2251), .O(\u_sol_motor/hedef_duty[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7800 */ ;
    defparam LUT__5516.LUTMASK = 16'h7800;
    EFX_LUT4 LUT__5517 (.I0(n2242), .I1(\sol_motor[15] ), .I2(\sol_motor[2] ), 
            .I3(n2251), .O(\u_sol_motor/hedef_duty[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb4ff */ ;
    defparam LUT__5517.LUTMASK = 16'hb4ff;
    EFX_LUT4 LUT__5518 (.I0(n2235), .I1(\sol_motor[15] ), .O(n2274)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5518.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5519 (.I0(\sol_motor[3] ), .I1(n2274), .I2(n2251), .O(\u_sol_motor/hedef_duty[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5519.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5520 (.I0(\sol_motor[3] ), .I1(n2235), .I2(\sol_motor[15] ), 
            .I3(\sol_motor[4] ), .O(n2275)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4fb0 */ ;
    defparam LUT__5520.LUTMASK = 16'h4fb0;
    EFX_LUT4 LUT__5521 (.I0(n2275), .I1(n2251), .O(\u_sol_motor/hedef_duty[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5521.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5522 (.I0(\sol_motor[4] ), .I1(\sol_motor[3] ), .I2(n2235), 
            .I3(\sol_motor[15] ), .O(n2276)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hef00 */ ;
    defparam LUT__5522.LUTMASK = 16'hef00;
    EFX_LUT4 LUT__5523 (.I0(\sol_motor[5] ), .I1(n2276), .I2(n2251), .O(\u_sol_motor/hedef_duty[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5523.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5524 (.I0(n2229), .I1(n2235), .O(n2277)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5524.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5525 (.I0(n2277), .I1(\sol_motor[15] ), .I2(\sol_motor[6] ), 
            .I3(n2251), .O(\u_sol_motor/hedef_duty[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb4ff */ ;
    defparam LUT__5525.LUTMASK = 16'hb4ff;
    EFX_LUT4 LUT__5526 (.I0(\sol_motor[6] ), .I1(n2277), .I2(\sol_motor[15] ), 
            .I3(\sol_motor[7] ), .O(n2278)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4fb0 */ ;
    defparam LUT__5526.LUTMASK = 16'h4fb0;
    EFX_LUT4 LUT__5527 (.I0(n2278), .I1(n2251), .O(\u_sol_motor/hedef_duty[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbbbb */ ;
    defparam LUT__5527.LUTMASK = 16'hbbbb;
    EFX_LUT4 LUT__5528 (.I0(n2236), .I1(\sol_motor[15] ), .I2(\sol_motor[8] ), 
            .I3(n2251), .O(\u_sol_motor/hedef_duty[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb4ff */ ;
    defparam LUT__5528.LUTMASK = 16'hb4ff;
    EFX_LUT4 LUT__5529 (.I0(\sol_motor[9] ), .I1(n2240), .I2(n2251), .O(\u_sol_motor/hedef_duty[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5529.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5530 (.I0(n2237), .I1(\sol_motor[15] ), .I2(\sol_motor[10] ), 
            .I3(n2251), .O(\u_sol_motor/hedef_duty[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb400 */ ;
    defparam LUT__5530.LUTMASK = 16'hb400;
    EFX_LUT4 LUT__5531 (.I0(n2248), .I1(n2250), .O(\u_sol_motor/hedef_duty[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbbbb */ ;
    defparam LUT__5531.LUTMASK = 16'hbbbb;
    EFX_LUT4 LUT__5532 (.I0(\u_sag_motor/yon[1] ), .I1(\u_sag_motor/yon[0] ), 
            .O(n2279)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5532.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5533 (.I0(\u_sag_motor/bekle[0] ), .I1(n2279), .O(\u_sag_motor/n219 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5533.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5534 (.I0(\u_sag_motor/bekle[6] ), .I1(\u_sag_motor/bekle[5] ), 
            .I2(\u_sag_motor/bekle[7] ), .I3(\u_sag_motor/bekle[8] ), .O(n2280)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h001f */ ;
    defparam LUT__5534.LUTMASK = 16'h001f;
    EFX_LUT4 LUT__5535 (.I0(\u_sag_motor/bekle[11] ), .I1(\u_sag_motor/bekle[12] ), 
            .I2(\u_sag_motor/bekle[13] ), .I3(\u_sag_motor/bekle[14] ), 
            .O(n2281)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5535.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5536 (.I0(n2280), .I1(\u_sag_motor/bekle[10] ), .I2(\u_sag_motor/bekle[9] ), 
            .I3(n2281), .O(n2282)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbf00 */ ;
    defparam LUT__5536.LUTMASK = 16'hbf00;
    EFX_LUT4 LUT__5537 (.I0(n2282), .I1(\u_sag_motor/bekle[16] ), .I2(\u_sag_motor/bekle[15] ), 
            .O(n2283)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5537.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5538 (.I0(\sag_motor[0] ), .I1(\sag_motor[1] ), .O(n2284)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5538.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5539 (.I0(\sag_motor[3] ), .I1(\sag_motor[4] ), .I2(\sag_motor[5] ), 
            .O(n2285)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5539.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5540 (.I0(\sag_motor[2] ), .I1(n2284), .I2(n2285), .O(n2286)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5540.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5541 (.I0(\sag_motor[6] ), .I1(\sag_motor[7] ), .I2(\sag_motor[8] ), 
            .I3(n2286), .O(n2287)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5541.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5542 (.I0(\sag_motor[9] ), .I1(\sag_motor[10] ), .O(n2288)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5542.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5543 (.I0(\sag_motor[12] ), .I1(\sag_motor[13] ), .I2(\sag_motor[14] ), 
            .I3(\sag_motor[15] ), .O(n2289)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5543.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5544 (.I0(\sag_motor[11] ), .I1(n2287), .I2(n2288), 
            .I3(n2289), .O(n2290)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4000 */ ;
    defparam LUT__5544.LUTMASK = 16'h4000;
    EFX_LUT4 LUT__5545 (.I0(n2290), .I1(\u_sag_motor/yon[1] ), .I2(\sag_motor[15] ), 
            .I3(\u_sag_motor/yon[0] ), .O(n2291)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hfe3f */ ;
    defparam LUT__5545.LUTMASK = 16'hfe3f;
    EFX_LUT4 LUT__5546 (.I0(\por_say[20] ), .I1(n2279), .I2(n2283), .I3(n2291), 
            .O(ceg_net82)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h80ff */ ;
    defparam LUT__5546.LUTMASK = 16'h80ff;
    EFX_LUT4 LUT__5547 (.I0(\sag_motor[6] ), .I1(\sag_motor[7] ), .O(n2292)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5547.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5548 (.I0(n2285), .I1(\sag_motor[2] ), .I2(\sag_motor[8] ), 
            .I3(n2292), .O(n2293)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd000 */ ;
    defparam LUT__5548.LUTMASK = 16'hd000;
    EFX_LUT4 LUT__5549 (.I0(n2293), .I1(n2288), .I2(\sag_motor[11] ), 
            .O(n2294)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb0b0 */ ;
    defparam LUT__5549.LUTMASK = 16'hb0b0;
    EFX_LUT4 LUT__5550 (.I0(\sag_motor[2] ), .I1(\sag_motor[3] ), .I2(\sag_motor[4] ), 
            .I3(\sag_motor[5] ), .O(n2295)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5550.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5551 (.I0(\sag_motor[6] ), .I1(\sag_motor[7] ), .I2(\sag_motor[8] ), 
            .I3(n2295), .O(n2296)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5551.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5552 (.I0(n2296), .I1(\sag_motor[9] ), .I2(\sag_motor[10] ), 
            .I3(\sag_motor[11] ), .O(n2297)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00bf */ ;
    defparam LUT__5552.LUTMASK = 16'h00bf;
    EFX_LUT4 LUT__5553 (.I0(\sag_motor[12] ), .I1(\sag_motor[13] ), .I2(\sag_motor[14] ), 
            .I3(\sag_motor[15] ), .O(n2298)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5553.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5554 (.I0(n2297), .I1(n2298), .I2(n2294), .I3(n2289), 
            .O(n2299)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb0bb */ ;
    defparam LUT__5554.LUTMASK = 16'hb0bb;
    EFX_LUT4 LUT__5555 (.I0(n2299), .I1(\sag_motor[0] ), .O(\u_sag_motor/hedef_duty[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5555.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5556 (.I0(\sag_motor[15] ), .I1(n2279), .O(\u_sag_motor/n193 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5556.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5557 (.I0(n2290), .I1(n2068), .I2(n2283), .O(n2300)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5557.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5558 (.I0(n2300), .I1(\por_say[20] ), .I2(n2279), .I3(n2291), 
            .O(ceg_net83)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h40ff */ ;
    defparam LUT__5558.LUTMASK = 16'h40ff;
    EFX_LUT4 LUT__5559 (.I0(\pwm_sayac[1] ), .I1(\pwm_sayac[0] ), .I2(\u_sag_motor/duty[1] ), 
            .I3(\u_sag_motor/duty[0] ), .O(n2301)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8eaf */ ;
    defparam LUT__5559.LUTMASK = 16'h8eaf;
    EFX_LUT4 LUT__5560 (.I0(\pwm_sayac[3] ), .I1(\u_sag_motor/duty[3] ), 
            .O(n2302)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5560.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5561 (.I0(\pwm_sayac[2] ), .I1(\u_sag_motor/duty[2] ), 
            .I2(n2301), .I3(n2302), .O(n2303)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00b2 */ ;
    defparam LUT__5561.LUTMASK = 16'h00b2;
    EFX_LUT4 LUT__5562 (.I0(\u_sag_motor/duty[3] ), .I1(\pwm_sayac[3] ), 
            .O(n2304)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5562.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5563 (.I0(\pwm_sayac[4] ), .I1(n2303), .I2(n2304), .I3(\u_sag_motor/duty[4] ), 
            .O(n2305)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'ha8fe */ ;
    defparam LUT__5563.LUTMASK = 16'ha8fe;
    EFX_LUT4 LUT__5564 (.I0(\pwm_sayac[5] ), .I1(\u_sag_motor/duty[5] ), 
            .I2(\pwm_sayac[6] ), .I3(\u_sag_motor/duty[6] ), .O(n2306)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h9009 */ ;
    defparam LUT__5564.LUTMASK = 16'h9009;
    EFX_LUT4 LUT__5565 (.I0(\pwm_sayac[6] ), .I1(\u_sag_motor/duty[6] ), 
            .I2(\u_sag_motor/duty[5] ), .I3(\pwm_sayac[5] ), .O(n2307)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd4dd */ ;
    defparam LUT__5565.LUTMASK = 16'hd4dd;
    EFX_LUT4 LUT__5566 (.I0(n2306), .I1(n2305), .I2(n2307), .O(n2308)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7070 */ ;
    defparam LUT__5566.LUTMASK = 16'h7070;
    EFX_LUT4 LUT__5567 (.I0(\pwm_sayac[8] ), .I1(\u_sag_motor/duty[8] ), 
            .O(n2309)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5567.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5568 (.I0(\pwm_sayac[11] ), .I1(\u_sag_motor/duty[11] ), 
            .I2(\pwm_sayac[10] ), .I3(\u_sag_motor/duty[10] ), .O(n2310)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb0bb */ ;
    defparam LUT__5568.LUTMASK = 16'hb0bb;
    EFX_LUT4 LUT__5569 (.I0(\u_sag_motor/duty[9] ), .I1(\pwm_sayac[9] ), 
            .I2(n2309), .I3(n2310), .O(n2311)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0d00 */ ;
    defparam LUT__5569.LUTMASK = 16'h0d00;
    EFX_LUT4 LUT__5570 (.I0(\pwm_sayac[7] ), .I1(\u_sag_motor/duty[7] ), 
            .I2(n2308), .I3(n2311), .O(n2312)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h2b00 */ ;
    defparam LUT__5570.LUTMASK = 16'h2b00;
    EFX_LUT4 LUT__5571 (.I0(\u_sag_motor/duty[8] ), .I1(\pwm_sayac[8] ), 
            .O(n2313)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5571.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5572 (.I0(\pwm_sayac[9] ), .I1(\u_sag_motor/duty[9] ), 
            .I2(n2313), .I3(n2310), .O(n2314)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb200 */ ;
    defparam LUT__5572.LUTMASK = 16'hb200;
    EFX_LUT4 LUT__5573 (.I0(\pwm_sayac[11] ), .I1(\u_sag_motor/duty[11] ), 
            .I2(\u_sag_motor/duty[10] ), .I3(\pwm_sayac[10] ), .O(n2315)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd4dd */ ;
    defparam LUT__5573.LUTMASK = 16'hd4dd;
    EFX_LUT4 LUT__5574 (.I0(n2314), .I1(n2315), .O(n2316)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5574.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5575 (.I0(n2312), .I1(\u_sag_motor/yon[0] ), .I2(n2316), 
            .O(\u_sag_motor/n222 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5575.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5576 (.I0(n2312), .I1(\u_sag_motor/yon[1] ), .I2(n2316), 
            .O(\u_sag_motor/n225 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5576.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5577 (.I0(\sag_motor[15] ), .I1(n2290), .I2(n2279), 
            .O(\u_sag_motor/n194 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5577.LUTMASK = 16'h1010;
    EFX_LUT4 LUT__5578 (.I0(\u_sag_motor/n156 ), .I1(n2279), .O(\u_sag_motor/n218 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5578.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5579 (.I0(\u_sag_motor/n155 ), .I1(n2279), .O(\u_sag_motor/n217 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5579.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5580 (.I0(\u_sag_motor/n154 ), .I1(n2279), .O(\u_sag_motor/n216 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5580.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5581 (.I0(\u_sag_motor/n153 ), .I1(n2279), .O(\u_sag_motor/n215 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5581.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5582 (.I0(\u_sag_motor/n152 ), .I1(n2279), .O(\u_sag_motor/n214 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5582.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5583 (.I0(\u_sag_motor/n151 ), .I1(n2279), .O(\u_sag_motor/n213 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5583.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5584 (.I0(\u_sag_motor/n150 ), .I1(n2279), .O(\u_sag_motor/n212 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5584.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5585 (.I0(\u_sag_motor/n149 ), .I1(n2279), .O(\u_sag_motor/n211 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5585.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5586 (.I0(\u_sag_motor/n148 ), .I1(n2279), .O(\u_sag_motor/n210 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5586.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5587 (.I0(\u_sag_motor/n147 ), .I1(n2279), .O(\u_sag_motor/n209 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5587.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5588 (.I0(\u_sag_motor/n146 ), .I1(n2279), .O(\u_sag_motor/n208 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5588.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5589 (.I0(\u_sag_motor/n145 ), .I1(n2279), .O(\u_sag_motor/n207 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5589.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5590 (.I0(\u_sag_motor/n144 ), .I1(n2279), .O(\u_sag_motor/n206 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5590.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5591 (.I0(\u_sag_motor/n143 ), .I1(n2279), .O(\u_sag_motor/n205 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5591.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5592 (.I0(\u_sag_motor/n142 ), .I1(n2279), .O(\u_sag_motor/n204 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5592.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5593 (.I0(\u_sag_motor/n141 ), .I1(n2279), .O(\u_sag_motor/n203 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5593.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5594 (.I0(\sag_motor[0] ), .I1(\sag_motor[15] ), .I2(n2299), 
            .I3(\sag_motor[1] ), .O(\u_sag_motor/hedef_duty[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0708 */ ;
    defparam LUT__5594.LUTMASK = 16'h0708;
    EFX_LUT4 LUT__5595 (.I0(n2284), .I1(\sag_motor[15] ), .I2(n2299), 
            .I3(\sag_motor[2] ), .O(\u_sag_motor/hedef_duty[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hfbf4 */ ;
    defparam LUT__5595.LUTMASK = 16'hfbf4;
    EFX_LUT4 LUT__5596 (.I0(\sag_motor[2] ), .I1(n2284), .O(n2317)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5596.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5597 (.I0(n2317), .I1(\sag_motor[15] ), .I2(n2299), 
            .I3(\sag_motor[3] ), .O(\u_sag_motor/hedef_duty[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b04 */ ;
    defparam LUT__5597.LUTMASK = 16'h0b04;
    EFX_LUT4 LUT__5598 (.I0(\sag_motor[3] ), .I1(n2317), .O(n2318)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5598.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5599 (.I0(n2318), .I1(\sag_motor[15] ), .I2(n2299), 
            .I3(\sag_motor[4] ), .O(\u_sag_motor/hedef_duty[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b04 */ ;
    defparam LUT__5599.LUTMASK = 16'h0b04;
    EFX_LUT4 LUT__5600 (.I0(\sag_motor[4] ), .I1(\sag_motor[3] ), .I2(n2317), 
            .I3(\sag_motor[15] ), .O(n2319)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hef00 */ ;
    defparam LUT__5600.LUTMASK = 16'hef00;
    EFX_LUT4 LUT__5601 (.I0(n2299), .I1(\sag_motor[5] ), .I2(n2319), .O(\u_sag_motor/hedef_duty[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1414 */ ;
    defparam LUT__5601.LUTMASK = 16'h1414;
    EFX_LUT4 LUT__5602 (.I0(n2286), .I1(\sag_motor[15] ), .I2(n2299), 
            .I3(\sag_motor[6] ), .O(\u_sag_motor/hedef_duty[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hfbf4 */ ;
    defparam LUT__5602.LUTMASK = 16'hfbf4;
    EFX_LUT4 LUT__5603 (.I0(\sag_motor[6] ), .I1(n2286), .I2(\sag_motor[15] ), 
            .I3(\sag_motor[7] ), .O(n2320)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4fb0 */ ;
    defparam LUT__5603.LUTMASK = 16'h4fb0;
    EFX_LUT4 LUT__5604 (.I0(n2299), .I1(n2320), .O(\u_sag_motor/hedef_duty[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'heeee */ ;
    defparam LUT__5604.LUTMASK = 16'heeee;
    EFX_LUT4 LUT__5605 (.I0(\sag_motor[7] ), .I1(\sag_motor[6] ), .I2(n2286), 
            .I3(\sag_motor[15] ), .O(n2321)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hef00 */ ;
    defparam LUT__5605.LUTMASK = 16'hef00;
    EFX_LUT4 LUT__5606 (.I0(n2299), .I1(\sag_motor[8] ), .I2(n2321), .O(\u_sag_motor/hedef_duty[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbebe */ ;
    defparam LUT__5606.LUTMASK = 16'hbebe;
    EFX_LUT4 LUT__5607 (.I0(n2287), .I1(\sag_motor[15] ), .I2(n2299), 
            .I3(\sag_motor[9] ), .O(\u_sag_motor/hedef_duty[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b04 */ ;
    defparam LUT__5607.LUTMASK = 16'h0b04;
    EFX_LUT4 LUT__5608 (.I0(\sag_motor[9] ), .I1(n2287), .I2(\sag_motor[15] ), 
            .I3(\sag_motor[10] ), .O(n2322)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4fb0 */ ;
    defparam LUT__5608.LUTMASK = 16'h4fb0;
    EFX_LUT4 LUT__5609 (.I0(n2299), .I1(n2322), .O(\u_sag_motor/hedef_duty[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5609.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5610 (.I0(n2287), .I1(n2288), .O(n2323)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5610.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5611 (.I0(n2323), .I1(\sag_motor[15] ), .I2(n2299), 
            .I3(\sag_motor[11] ), .O(\u_sag_motor/hedef_duty[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hfbf4 */ ;
    defparam LUT__5611.LUTMASK = 16'hfbf4;
    EFX_LUT4 LUT__5612 (.I0(\u_lamba/tik_sayac[18] ), .I1(\u_lamba/tik_sayac[23] ), 
            .I2(\u_lamba/tik_sayac[24] ), .I3(\u_lamba/tik_sayac[26] ), 
            .O(n2324)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5612.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5613 (.I0(\u_lamba/tik_sayac[19] ), .I1(\u_lamba/tik_sayac[20] ), 
            .I2(\u_lamba/tik_sayac[21] ), .I3(\u_lamba/tik_sayac[22] ), 
            .O(n2325)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5613.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5614 (.I0(\u_lamba/tik_sayac[25] ), .I1(\u_lamba/tik_sayac[31] ), 
            .I2(\u_lamba/tik_sayac[2] ), .I3(\u_lamba/tik_sayac[3] ), .O(n2326)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5614.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5615 (.I0(\u_lamba/tik_sayac[27] ), .I1(\u_lamba/tik_sayac[28] ), 
            .I2(\u_lamba/tik_sayac[29] ), .I3(\u_lamba/tik_sayac[30] ), 
            .O(n2327)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5615.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5616 (.I0(n2324), .I1(n2325), .I2(n2326), .I3(n2327), 
            .O(n2328)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5616.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5617 (.I0(\u_lamba/tik_sayac[11] ), .I1(\u_lamba/tik_sayac[17] ), 
            .I2(\u_lamba/tik_sayac[8] ), .I3(\u_lamba/tik_sayac[9] ), .O(n2329)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5617.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5618 (.I0(\u_lamba/tik_sayac[4] ), .I1(\u_lamba/tik_sayac[5] ), 
            .I2(\u_lamba/tik_sayac[7] ), .I3(\u_lamba/tik_sayac[6] ), .O(n2330)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5618.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5619 (.I0(\u_lamba/tik_sayac[12] ), .I1(\u_lamba/tik_sayac[13] ), 
            .I2(\u_lamba/tik_sayac[14] ), .I3(\u_lamba/tik_sayac[15] ), 
            .O(n2331)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5619.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5620 (.I0(\u_lamba/tik_sayac[10] ), .I1(\u_lamba/tik_sayac[16] ), 
            .I2(n2066), .I3(n2331), .O(n2332)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5620.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5621 (.I0(n2328), .I1(n2329), .I2(n2330), .I3(n2332), 
            .O(\u_lamba/equal_3/n63 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7fff */ ;
    defparam LUT__5621.LUTMASK = 16'h7fff;
    EFX_LUT4 LUT__5622 (.I0(\u_kumanda/y_reg[8] ), .I1(\u_kumanda/y_reg[9] ), 
            .O(n2333)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5622.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5623 (.I0(\u_kumanda/y_reg[11] ), .I1(n2333), .O(n2334)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5623.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5624 (.I0(\u_kumanda/y_reg[0] ), .I1(\u_kumanda/y_reg[1] ), 
            .I2(\u_kumanda/y_reg[2] ), .O(n2335)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5624.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5625 (.I0(\u_kumanda/y_reg[3] ), .I1(\u_kumanda/y_reg[4] ), 
            .I2(\u_kumanda/y_reg[5] ), .I3(n2335), .O(n2336)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5625.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5626 (.I0(\u_kumanda/y_reg[7] ), .I1(\u_kumanda/y_reg[6] ), 
            .I2(n2336), .I3(\u_kumanda/y_reg[11] ), .O(n2337)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00ef */ ;
    defparam LUT__5626.LUTMASK = 16'h00ef;
    EFX_LUT4 LUT__5627 (.I0(\u_kumanda/y_reg[8] ), .I1(\u_kumanda/y_reg[9] ), 
            .I2(n2337), .O(n2338)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5627.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5628 (.I0(\u_kumanda/y_reg[11] ), .I1(n2335), .O(n2339)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5628.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5629 (.I0(\u_kumanda/y_reg[3] ), .I1(\u_kumanda/y_reg[4] ), 
            .I2(\u_kumanda/y_reg[5] ), .I3(n2339), .O(n2340)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7ffe */ ;
    defparam LUT__5629.LUTMASK = 16'h7ffe;
    EFX_LUT4 LUT__5630 (.I0(\u_kumanda/y_reg[6] ), .I1(\u_kumanda/y_reg[7] ), 
            .I2(\u_kumanda/y_reg[11] ), .I3(n2340), .O(n2341)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8100 */ ;
    defparam LUT__5630.LUTMASK = 16'h8100;
    EFX_LUT4 LUT__5631 (.I0(\u_kumanda/y_reg[10] ), .I1(\u_kumanda/y_reg[11] ), 
            .O(n2342)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6666 */ ;
    defparam LUT__5631.LUTMASK = 16'h6666;
    EFX_LUT4 LUT__5632 (.I0(n2338), .I1(n2334), .I2(n2341), .I3(n2342), 
            .O(\u_kumanda/u_map_y/over[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00f1 */ ;
    defparam LUT__5632.LUTMASK = 16'h00f1;
    EFX_LUT4 LUT__5633 (.I0(n2334), .I1(n2338), .I2(n2341), .I3(\u_kumanda/y_reg[10] ), 
            .O(n2343)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0c0a */ ;
    defparam LUT__5633.LUTMASK = 16'h0c0a;
    EFX_LUT4 LUT__5634 (.I0(\u_kumanda/y_reg[8] ), .I1(n2337), .I2(\u_kumanda/y_reg[11] ), 
            .I3(n2341), .O(n2344)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0f57 */ ;
    defparam LUT__5634.LUTMASK = 16'h0f57;
    EFX_LUT4 LUT__5635 (.I0(n2343), .I1(\u_kumanda/y_reg[9] ), .I2(n2344), 
            .O(\u_kumanda/u_map_y/over[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1414 */ ;
    defparam LUT__5635.LUTMASK = 16'h1414;
    EFX_LUT4 LUT__5636 (.I0(n2343), .I1(n2341), .I2(\u_kumanda/y_reg[8] ), 
            .I3(n2337), .O(\u_kumanda/u_map_y/over[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1cc1 */ ;
    defparam LUT__5636.LUTMASK = 16'h1cc1;
    EFX_LUT4 LUT__5637 (.I0(\u_kumanda/y_reg[11] ), .I1(n2336), .I2(\u_kumanda/y_reg[6] ), 
            .I3(n2340), .O(n2345)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0fae */ ;
    defparam LUT__5637.LUTMASK = 16'h0fae;
    EFX_LUT4 LUT__5638 (.I0(n2343), .I1(\u_kumanda/y_reg[7] ), .I2(n2345), 
            .O(\u_kumanda/u_map_y/over[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4141 */ ;
    defparam LUT__5638.LUTMASK = 16'h4141;
    EFX_LUT4 LUT__5639 (.I0(\u_kumanda/y_reg[11] ), .I1(n2336), .I2(\u_kumanda/y_reg[6] ), 
            .I3(n2340), .O(n2346)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1ee1 */ ;
    defparam LUT__5639.LUTMASK = 16'h1ee1;
    EFX_LUT4 LUT__5640 (.I0(n2343), .I1(n2346), .O(\u_kumanda/u_map_y/over[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5640.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5641 (.I0(n2335), .I1(\u_kumanda/y_reg[11] ), .I2(\u_kumanda/y_reg[3] ), 
            .I3(\u_kumanda/y_reg[4] ), .O(n2347)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h233f */ ;
    defparam LUT__5641.LUTMASK = 16'h233f;
    EFX_LUT4 LUT__5642 (.I0(n2343), .I1(\u_kumanda/y_reg[5] ), .I2(n2347), 
            .O(\u_kumanda/u_map_y/over[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1414 */ ;
    defparam LUT__5642.LUTMASK = 16'h1414;
    EFX_LUT4 LUT__5643 (.I0(\u_kumanda/y_reg[11] ), .I1(n2335), .I2(\u_kumanda/y_reg[3] ), 
            .I3(\u_kumanda/y_reg[4] ), .O(n2348)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4fb0 */ ;
    defparam LUT__5643.LUTMASK = 16'h4fb0;
    EFX_LUT4 LUT__5644 (.I0(n2343), .I1(n2348), .O(\u_kumanda/u_map_y/over[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5644.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5645 (.I0(n2343), .I1(n2339), .I2(\u_kumanda/y_reg[3] ), 
            .O(\u_kumanda/u_map_y/over[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4141 */ ;
    defparam LUT__5645.LUTMASK = 16'h4141;
    EFX_LUT4 LUT__5646 (.I0(\u_kumanda/y_reg[0] ), .I1(\u_kumanda/y_reg[1] ), 
            .O(n2349)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5646.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5647 (.I0(\u_kumanda/y_reg[11] ), .I1(n2349), .I2(n2343), 
            .I3(\u_kumanda/y_reg[2] ), .O(\u_kumanda/u_map_y/over[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e01 */ ;
    defparam LUT__5647.LUTMASK = 16'h0e01;
    EFX_LUT4 LUT__5648 (.I0(\u_kumanda/y_reg[11] ), .I1(\u_kumanda/y_reg[0] ), 
            .I2(n2343), .I3(\u_kumanda/y_reg[1] ), .O(\u_kumanda/u_map_y/over[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b04 */ ;
    defparam LUT__5648.LUTMASK = 16'h0b04;
    EFX_LUT4 LUT__5649 (.I0(n2343), .I1(\u_kumanda/y_reg[0] ), .O(\u_kumanda/u_map_y/over[0] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5649.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5650 (.I0(\u_lamba/s_4hz[3] ), .I1(\u_lamba/s_4hz[4] ), 
            .I2(\u_lamba/s_4hz[5] ), .I3(\u_lamba/s_4hz[6] ), .O(n2350)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5650.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5651 (.I0(\u_lamba/s_4hz[0] ), .I1(\u_lamba/s_4hz[1] ), 
            .I2(\u_lamba/s_4hz[2] ), .O(n2351)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5651.LUTMASK = 16'h1010;
    EFX_LUT4 LUT__5652 (.I0(\u_lamba/s_4hz[7] ), .I1(\u_lamba/s_4hz[8] ), 
            .I2(n2350), .I3(n2351), .O(n2352)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5652.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5653 (.I0(\u_lamba/s_4hz[0] ), .I1(n2352), .O(\u_lamba/n154 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5653.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5654 (.I0(\u_lamba/s_1hz[3] ), .I1(\u_lamba/s_1hz[4] ), 
            .I2(\u_lamba/s_1hz[5] ), .I3(\u_lamba/s_1hz[6] ), .O(n2353)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4000 */ ;
    defparam LUT__5654.LUTMASK = 16'h4000;
    EFX_LUT4 LUT__5655 (.I0(\u_lamba/s_1hz[2] ), .I1(\u_lamba/s_1hz[1] ), 
            .I2(\u_lamba/s_1hz[0] ), .O(n2354)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5655.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5656 (.I0(\u_lamba/s_1hz[7] ), .I1(\u_lamba/s_1hz[8] ), 
            .I2(n2353), .I3(n2354), .O(n2355)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5656.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5657 (.I0(\u_lamba/equal_3/n63 ), .I1(n2355), .O(\u_lamba/n679 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5657.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5658 (.I0(\u_lamba/s_15hz[4] ), .I1(\u_lamba/s_15hz[5] ), 
            .I2(\u_lamba/s_15hz[3] ), .I3(\u_lamba/s_15hz[6] ), .O(n2356)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5658.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5659 (.I0(\u_lamba/s_15hz[0] ), .I1(\u_lamba/s_15hz[1] ), 
            .I2(\u_lamba/s_15hz[2] ), .O(n2357)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5659.LUTMASK = 16'h1010;
    EFX_LUT4 LUT__5660 (.I0(\u_lamba/s_15hz[7] ), .I1(\u_lamba/s_15hz[8] ), 
            .I2(n2356), .I3(n2357), .O(n2358)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4000 */ ;
    defparam LUT__5660.LUTMASK = 16'h4000;
    EFX_LUT4 LUT__5661 (.I0(\u_lamba/s_15hz[0] ), .I1(n2358), .O(\u_lamba/n178 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5661.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5662 (.I0(\u_lamba/equal_3/n63 ), .I1(n2352), .O(\u_lamba/n680 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5662.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5663 (.I0(\u_lamba/equal_3/n63 ), .I1(n2358), .O(\u_lamba/n681 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5663.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5664 (.I0(\u_lamba/fren_kalan_ms[12] ), .I1(\u_lamba/fren_kalan_ms[13] ), 
            .I2(\u_lamba/fren_kalan_ms[14] ), .I3(\u_lamba/fren_kalan_ms[15] ), 
            .O(n2359)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5664.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5665 (.I0(\u_lamba/fren_kalan_ms[8] ), .I1(\u_lamba/fren_kalan_ms[9] ), 
            .I2(\u_lamba/fren_kalan_ms[10] ), .I3(\u_lamba/fren_kalan_ms[11] ), 
            .O(n2360)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5665.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5666 (.I0(\u_lamba/fren_kalan_ms[4] ), .I1(\u_lamba/fren_kalan_ms[5] ), 
            .I2(\u_lamba/fren_kalan_ms[6] ), .I3(\u_lamba/fren_kalan_ms[7] ), 
            .O(n2361)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5666.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5667 (.I0(\u_lamba/fren_kalan_ms[0] ), .I1(\u_lamba/fren_kalan_ms[1] ), 
            .I2(\u_lamba/fren_kalan_ms[2] ), .I3(\u_lamba/fren_kalan_ms[3] ), 
            .O(n2362)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5667.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5668 (.I0(n2359), .I1(n2360), .I2(n2361), .I3(n2362), 
            .O(n2363)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5668.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5669 (.I0(\u_lamba/equal_3/n63 ), .I1(n2363), .O(\u_lamba/n413 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5669.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5670 (.I0(\u_lamba/toplam[3] ), .I1(\u_lamba/toplam[2] ), 
            .I2(\u_lamba/toplam[1] ), .I3(\u_lamba/toplam[0] ), .O(n2364)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5670.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5671 (.I0(\u_lamba/toplam[6] ), .I1(\u_lamba/toplam[5] ), 
            .I2(\u_lamba/toplam[4] ), .O(n2365)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5671.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5672 (.I0(\u_lamba/toplam[7] ), .I1(n2364), .I2(n2365), 
            .O(n2366)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4040 */ ;
    defparam LUT__5672.LUTMASK = 16'h4040;
    EFX_LUT4 LUT__5673 (.I0(n2366), .I1(\u_lamba/toplam[16] ), .I2(\u_lamba/toplam[8] ), 
            .O(\u_lamba/buyukluk[8] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb4b4 */ ;
    defparam LUT__5673.LUTMASK = 16'hb4b4;
    EFX_LUT4 LUT__5674 (.I0(\u_lamba/onceki_buyukluk[8] ), .I1(\u_lamba/buyukluk[8] ), 
            .O(n2367)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5674.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5675 (.I0(n2364), .I1(\u_lamba/toplam[16] ), .I2(\u_lamba/toplam[4] ), 
            .O(\u_lamba/buyukluk[4] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb4b4 */ ;
    defparam LUT__5675.LUTMASK = 16'hb4b4;
    EFX_LUT4 LUT__5676 (.I0(\u_lamba/toplam[0] ), .I1(\u_lamba/toplam[1] ), 
            .I2(\u_lamba/toplam[16] ), .I3(\u_lamba/onceki_buyukluk[1] ), 
            .O(n2368)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8300 */ ;
    defparam LUT__5676.LUTMASK = 16'h8300;
    EFX_LUT4 LUT__5677 (.I0(\u_lamba/toplam[1] ), .I1(\u_lamba/onceki_buyukluk[0] ), 
            .I2(\u_lamba/onceki_buyukluk[1] ), .I3(\u_lamba/toplam[0] ), 
            .O(n2369)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00d4 */ ;
    defparam LUT__5677.LUTMASK = 16'h00d4;
    EFX_LUT4 LUT__5678 (.I0(\u_lamba/toplam[1] ), .I1(\u_lamba/toplam[0] ), 
            .I2(\u_lamba/toplam[16] ), .I3(\u_lamba/toplam[2] ), .O(\u_lamba/buyukluk[2] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1fe0 */ ;
    defparam LUT__5678.LUTMASK = 16'h1fe0;
    EFX_LUT4 LUT__5679 (.I0(\u_lamba/onceki_buyukluk[2] ), .I1(n2368), .I2(n2369), 
            .I3(\u_lamba/buyukluk[2] ), .O(n2370)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'ha8fe */ ;
    defparam LUT__5679.LUTMASK = 16'ha8fe;
    EFX_LUT4 LUT__5680 (.I0(\u_lamba/buyukluk[4] ), .I1(\u_lamba/onceki_buyukluk[4] ), 
            .I2(n2370), .I3(\u_lamba/onceki_buyukluk[3] ), .O(n2371)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd000 */ ;
    defparam LUT__5680.LUTMASK = 16'hd000;
    EFX_LUT4 LUT__5681 (.I0(\u_lamba/toplam[2] ), .I1(\u_lamba/buyukluk[2] ), 
            .I2(\u_lamba/toplam[16] ), .I3(\u_lamba/toplam[3] ), .O(\u_lamba/buyukluk[3] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1fe0 */ ;
    defparam LUT__5681.LUTMASK = 16'h1fe0;
    EFX_LUT4 LUT__5682 (.I0(\u_lamba/onceki_buyukluk[4] ), .I1(\u_lamba/toplam[4] ), 
            .I2(\u_lamba/toplam[3] ), .O(n2372)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1414 */ ;
    defparam LUT__5682.LUTMASK = 16'h1414;
    EFX_LUT4 LUT__5683 (.I0(n2370), .I1(\u_lamba/onceki_buyukluk[3] ), .I2(\u_lamba/buyukluk[3] ), 
            .I3(n2372), .O(n2373)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h000e */ ;
    defparam LUT__5683.LUTMASK = 16'h000e;
    EFX_LUT4 LUT__5684 (.I0(\u_lamba/toplam[5] ), .I1(\u_lamba/toplam[4] ), 
            .O(n2374)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5684.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5685 (.I0(n2364), .I1(n2374), .I2(\u_lamba/toplam[16] ), 
            .I3(\u_lamba/toplam[6] ), .O(\u_lamba/buyukluk[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f70 */ ;
    defparam LUT__5685.LUTMASK = 16'h8f70;
    EFX_LUT4 LUT__5686 (.I0(n2364), .I1(n2365), .I2(\u_lamba/toplam[16] ), 
            .I3(\u_lamba/toplam[7] ), .O(\u_lamba/buyukluk[7] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8f70 */ ;
    defparam LUT__5686.LUTMASK = 16'h8f70;
    EFX_LUT4 LUT__5687 (.I0(\u_lamba/buyukluk[7] ), .I1(\u_lamba/onceki_buyukluk[7] ), 
            .I2(\u_lamba/buyukluk[6] ), .I3(\u_lamba/onceki_buyukluk[6] ), 
            .O(n2375)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb0bb */ ;
    defparam LUT__5687.LUTMASK = 16'hb0bb;
    EFX_LUT4 LUT__5688 (.I0(\u_lamba/toplam[4] ), .I1(n2364), .I2(\u_lamba/toplam[16] ), 
            .I3(\u_lamba/toplam[5] ), .O(\u_lamba/buyukluk[5] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4fb0 */ ;
    defparam LUT__5688.LUTMASK = 16'h4fb0;
    EFX_LUT4 LUT__5689 (.I0(\u_lamba/buyukluk[5] ), .I1(\u_lamba/onceki_buyukluk[5] ), 
            .I2(\u_lamba/buyukluk[4] ), .I3(\u_lamba/onceki_buyukluk[4] ), 
            .O(n2376)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb0bb */ ;
    defparam LUT__5689.LUTMASK = 16'hb0bb;
    EFX_LUT4 LUT__5690 (.I0(n2371), .I1(n2373), .I2(n2375), .I3(n2376), 
            .O(n2377)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1000 */ ;
    defparam LUT__5690.LUTMASK = 16'h1000;
    EFX_LUT4 LUT__5691 (.I0(\u_lamba/onceki_buyukluk[6] ), .I1(\u_lamba/onceki_buyukluk[5] ), 
            .I2(\u_lamba/buyukluk[6] ), .I3(\u_lamba/buyukluk[5] ), .O(n2378)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8eaf */ ;
    defparam LUT__5691.LUTMASK = 16'h8eaf;
    EFX_LUT4 LUT__5692 (.I0(\u_lamba/onceki_buyukluk[7] ), .I1(n2378), .I2(\u_lamba/buyukluk[7] ), 
            .O(n2379)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7171 */ ;
    defparam LUT__5692.LUTMASK = 16'h7171;
    EFX_LUT4 LUT__5693 (.I0(\u_lamba/toplam[8] ), .I1(n2366), .I2(\u_lamba/toplam[16] ), 
            .I3(\u_lamba/toplam[9] ), .O(\u_lamba/buyukluk[9] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4fb0 */ ;
    defparam LUT__5693.LUTMASK = 16'h4fb0;
    EFX_LUT4 LUT__5694 (.I0(\u_lamba/buyukluk[9] ), .I1(\u_lamba/onceki_buyukluk[9] ), 
            .I2(\u_lamba/buyukluk[8] ), .I3(\u_lamba/onceki_buyukluk[8] ), 
            .O(n2380)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb0bb */ ;
    defparam LUT__5694.LUTMASK = 16'hb0bb;
    EFX_LUT4 LUT__5695 (.I0(n2377), .I1(n2379), .I2(n2367), .I3(n2380), 
            .O(n2381)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hfe00 */ ;
    defparam LUT__5695.LUTMASK = 16'hfe00;
    EFX_LUT4 LUT__5696 (.I0(\u_lamba/onceki_buyukluk[9] ), .I1(\u_lamba/buyukluk[9] ), 
            .O(n2382)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5696.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5697 (.I0(\u_lamba/toplam[9] ), .I1(\u_lamba/toplam[8] ), 
            .I2(\u_lamba/toplam[7] ), .O(n2383)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5697.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5698 (.I0(n2383), .I1(n2364), .I2(n2365), .I3(\u_lamba/toplam[16] ), 
            .O(n2384)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7f00 */ ;
    defparam LUT__5698.LUTMASK = 16'h7f00;
    EFX_LUT4 LUT__5699 (.I0(\u_lamba/toplam[10] ), .I1(n2384), .O(\u_lamba/buyukluk[10] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6666 */ ;
    defparam LUT__5699.LUTMASK = 16'h6666;
    EFX_LUT4 LUT__5700 (.I0(\u_lamba/onceki_buyukluk[10] ), .I1(\u_lamba/buyukluk[10] ), 
            .O(n2385)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5700.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5701 (.I0(\u_lamba/toplam[10] ), .I1(\u_lamba/toplam[9] ), 
            .I2(\u_lamba/toplam[8] ), .I3(\u_lamba/toplam[7] ), .O(n2386)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5701.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5702 (.I0(\u_lamba/toplam[13] ), .I1(\u_lamba/toplam[12] ), 
            .I2(\u_lamba/toplam[11] ), .O(n2387)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5702.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5703 (.I0(n2364), .I1(n2365), .I2(n2386), .I3(n2387), 
            .O(n2388)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5703.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5704 (.I0(n2388), .I1(\u_lamba/toplam[16] ), .I2(\u_lamba/onceki_buyukluk[14] ), 
            .I3(\u_lamba/toplam[14] ), .O(n2389)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b04 */ ;
    defparam LUT__5704.LUTMASK = 16'h0b04;
    EFX_LUT4 LUT__5705 (.I0(\u_lamba/toplam[14] ), .I1(\u_lamba/toplam[13] ), 
            .I2(\u_lamba/toplam[12] ), .I3(\u_lamba/toplam[11] ), .O(n2390)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5705.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5706 (.I0(n2364), .I1(n2365), .I2(n2386), .I3(n2390), 
            .O(n2391)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5706.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5707 (.I0(n2391), .I1(\u_lamba/toplam[16] ), .I2(\u_lamba/onceki_buyukluk[15] ), 
            .I3(\u_lamba/toplam[15] ), .O(n2392)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b00 */ ;
    defparam LUT__5707.LUTMASK = 16'h0b00;
    EFX_LUT4 LUT__5708 (.I0(\u_lamba/toplam[12] ), .I1(\u_lamba/toplam[11] ), 
            .O(n2393)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5708.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5709 (.I0(n2364), .I1(n2365), .I2(n2386), .I3(n2393), 
            .O(n2394)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8000 */ ;
    defparam LUT__5709.LUTMASK = 16'h8000;
    EFX_LUT4 LUT__5710 (.I0(n2394), .I1(\u_lamba/toplam[16] ), .I2(\u_lamba/onceki_buyukluk[13] ), 
            .I3(\u_lamba/toplam[13] ), .O(n2395)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b04 */ ;
    defparam LUT__5710.LUTMASK = 16'h0b04;
    EFX_LUT4 LUT__5711 (.I0(\u_lamba/toplam[15] ), .I1(\u_lamba/toplam[16] ), 
            .O(n2396)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5711.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5712 (.I0(\u_lamba/onceki_buyukluk[16] ), .I1(\u_lamba/onceki_buyukluk[15] ), 
            .I2(n2391), .I3(n2396), .O(n2397)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h5300 */ ;
    defparam LUT__5712.LUTMASK = 16'h5300;
    EFX_LUT4 LUT__5713 (.I0(n2389), .I1(n2392), .I2(n2395), .I3(n2397), 
            .O(n2398)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5713.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5714 (.I0(n2364), .I1(n2365), .I2(n2386), .O(n2399)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8080 */ ;
    defparam LUT__5714.LUTMASK = 16'h8080;
    EFX_LUT4 LUT__5715 (.I0(\u_lamba/onceki_buyukluk[12] ), .I1(\u_lamba/toplam[12] ), 
            .O(n2400)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5715.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5716 (.I0(\u_lamba/onceki_buyukluk[11] ), .I1(\u_lamba/toplam[16] ), 
            .I2(n2400), .I3(\u_lamba/toplam[11] ), .O(n2401)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h75f0 */ ;
    defparam LUT__5716.LUTMASK = 16'h75f0;
    EFX_LUT4 LUT__5717 (.I0(\u_lamba/toplam[12] ), .I1(\u_lamba/onceki_buyukluk[12] ), 
            .O(n2402)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1111 */ ;
    defparam LUT__5717.LUTMASK = 16'h1111;
    EFX_LUT4 LUT__5718 (.I0(n2399), .I1(\u_lamba/onceki_buyukluk[11] ), 
            .I2(n2402), .I3(\u_lamba/toplam[11] ), .O(n2403)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0fae */ ;
    defparam LUT__5718.LUTMASK = 16'h0fae;
    EFX_LUT4 LUT__5719 (.I0(n2403), .I1(n2399), .I2(n2401), .I3(\u_lamba/toplam[16] ), 
            .O(n2404)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd5f0 */ ;
    defparam LUT__5719.LUTMASK = 16'hd5f0;
    EFX_LUT4 LUT__5720 (.I0(n2382), .I1(n2385), .I2(n2404), .I3(n2398), 
            .O(n2405)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5720.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5721 (.I0(n2399), .I1(\u_lamba/toplam[16] ), .I2(\u_lamba/toplam[11] ), 
            .O(\u_lamba/buyukluk[11] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb4b4 */ ;
    defparam LUT__5721.LUTMASK = 16'hb4b4;
    EFX_LUT4 LUT__5722 (.I0(\u_lamba/toplam[10] ), .I1(n2384), .I2(\u_lamba/onceki_buyukluk[10] ), 
            .O(n2406)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h9090 */ ;
    defparam LUT__5722.LUTMASK = 16'h9090;
    EFX_LUT4 LUT__5723 (.I0(\u_lamba/onceki_buyukluk[11] ), .I1(\u_lamba/buyukluk[11] ), 
            .I2(n2406), .I3(\u_lamba/onceki_buyukluk[12] ), .O(n2407)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb200 */ ;
    defparam LUT__5723.LUTMASK = 16'hb200;
    EFX_LUT4 LUT__5724 (.I0(\u_lamba/toplam[11] ), .I1(n2399), .I2(\u_lamba/toplam[16] ), 
            .I3(\u_lamba/toplam[12] ), .O(\u_lamba/buyukluk[12] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4fb0 */ ;
    defparam LUT__5724.LUTMASK = 16'h4fb0;
    EFX_LUT4 LUT__5725 (.I0(\u_lamba/onceki_buyukluk[11] ), .I1(\u_lamba/buyukluk[11] ), 
            .I2(n2406), .I3(\u_lamba/buyukluk[12] ), .O(n2408)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00b2 */ ;
    defparam LUT__5725.LUTMASK = 16'h00b2;
    EFX_LUT4 LUT__5726 (.I0(n2394), .I1(\u_lamba/toplam[16] ), .I2(\u_lamba/toplam[13] ), 
            .O(\u_lamba/buyukluk[13] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb4b4 */ ;
    defparam LUT__5726.LUTMASK = 16'hb4b4;
    EFX_LUT4 LUT__5727 (.I0(\u_lamba/buyukluk[13] ), .I1(\u_lamba/onceki_buyukluk[13] ), 
            .I2(\u_lamba/buyukluk[12] ), .I3(\u_lamba/onceki_buyukluk[12] ), 
            .O(n2409)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb0bb */ ;
    defparam LUT__5727.LUTMASK = 16'hb0bb;
    EFX_LUT4 LUT__5728 (.I0(n2408), .I1(n2407), .I2(n2409), .I3(n2398), 
            .O(n2410)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hef00 */ ;
    defparam LUT__5728.LUTMASK = 16'hef00;
    EFX_LUT4 LUT__5729 (.I0(n2388), .I1(\u_lamba/toplam[16] ), .I2(\u_lamba/toplam[14] ), 
            .I3(\u_lamba/onceki_buyukluk[14] ), .O(n2411)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4b00 */ ;
    defparam LUT__5729.LUTMASK = 16'h4b00;
    EFX_LUT4 LUT__5730 (.I0(n2391), .I1(\u_lamba/toplam[16] ), .I2(\u_lamba/toplam[15] ), 
            .I3(\u_lamba/onceki_buyukluk[15] ), .O(n2412)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4b00 */ ;
    defparam LUT__5730.LUTMASK = 16'h4b00;
    EFX_LUT4 LUT__5731 (.I0(n2412), .I1(n2411), .I2(n2392), .I3(n2397), 
            .O(n2413)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h000e */ ;
    defparam LUT__5731.LUTMASK = 16'h000e;
    EFX_LUT4 LUT__5732 (.I0(n2391), .I1(n2396), .O(\u_lamba/buyukluk[16] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5732.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5733 (.I0(\u_lamba/buyukluk[16] ), .I1(\u_lamba/onceki_buyukluk[16] ), 
            .O(n2414)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5733.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5734 (.I0(n2413), .I1(n2414), .I2(\por_say[20] ), .O(n2415)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5734.LUTMASK = 16'h1010;
    EFX_LUT4 LUT__5735 (.I0(n2405), .I1(n2381), .I2(n2410), .I3(n2415), 
            .O(\u_lamba/n836 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf2ff */ ;
    defparam LUT__5735.LUTMASK = 16'hf2ff;
    EFX_LUT4 LUT__5736 (.I0(\sol_motor[1] ), .I1(\sol_motor[0] ), .I2(\sag_motor[1] ), 
            .I3(\sag_motor[0] ), .O(n2416)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8eaf */ ;
    defparam LUT__5736.LUTMASK = 16'h8eaf;
    EFX_LUT4 LUT__5737 (.I0(\sol_motor[3] ), .I1(\sag_motor[3] ), .I2(\sag_motor[4] ), 
            .O(n2417)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbcbc */ ;
    defparam LUT__5737.LUTMASK = 16'hbcbc;
    EFX_LUT4 LUT__5738 (.I0(\sol_motor[2] ), .I1(n2416), .I2(\sag_motor[2] ), 
            .I3(n2417), .O(n2418)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0071 */ ;
    defparam LUT__5738.LUTMASK = 16'h0071;
    EFX_LUT4 LUT__5739 (.I0(\sag_motor[3] ), .I1(\sol_motor[3] ), .I2(\sol_motor[4] ), 
            .O(n2419)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0707 */ ;
    defparam LUT__5739.LUTMASK = 16'h0707;
    EFX_LUT4 LUT__5740 (.I0(\sol_motor[2] ), .I1(n2416), .I2(\sag_motor[2] ), 
            .I3(n2419), .O(n2420)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7100 */ ;
    defparam LUT__5740.LUTMASK = 16'h7100;
    EFX_LUT4 LUT__5741 (.I0(\sol_motor[4] ), .I1(\sag_motor[3] ), .I2(\sol_motor[3] ), 
            .I3(\sag_motor[4] ), .O(n2421)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbaec */ ;
    defparam LUT__5741.LUTMASK = 16'hbaec;
    EFX_LUT4 LUT__5742 (.I0(\sag_motor[3] ), .I1(\sag_motor[4] ), .I2(\sol_motor[5] ), 
            .I3(\sag_motor[5] ), .O(n2422)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e01 */ ;
    defparam LUT__5742.LUTMASK = 16'h0e01;
    EFX_LUT4 LUT__5743 (.I0(n2418), .I1(n2420), .I2(n2422), .I3(n2421), 
            .O(n2423)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5743.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5744 (.I0(\sag_motor[3] ), .I1(\sag_motor[4] ), .I2(\sag_motor[5] ), 
            .I3(\sol_motor[5] ), .O(n2424)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1e00 */ ;
    defparam LUT__5744.LUTMASK = 16'h1e00;
    EFX_LUT4 LUT__5745 (.I0(\sol_motor[6] ), .I1(\sag_motor[6] ), .I2(n2285), 
            .I3(n2424), .O(n2425)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00d7 */ ;
    defparam LUT__5745.LUTMASK = 16'h00d7;
    EFX_LUT4 LUT__5746 (.I0(\sol_motor[7] ), .I1(\sag_motor[7] ), .O(n2426)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6666 */ ;
    defparam LUT__5746.LUTMASK = 16'h6666;
    EFX_LUT4 LUT__5747 (.I0(\sol_motor[6] ), .I1(\sag_motor[6] ), .I2(n2285), 
            .I3(n2426), .O(n2427)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf34d */ ;
    defparam LUT__5747.LUTMASK = 16'hf34d;
    EFX_LUT4 LUT__5748 (.I0(\sol_motor[8] ), .I1(\sag_motor[8] ), .O(n2428)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6666 */ ;
    defparam LUT__5748.LUTMASK = 16'h6666;
    EFX_LUT4 LUT__5749 (.I0(\sag_motor[3] ), .I1(\sag_motor[4] ), .I2(\sag_motor[5] ), 
            .I3(\sag_motor[6] ), .O(n2429)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hfe00 */ ;
    defparam LUT__5749.LUTMASK = 16'hfe00;
    EFX_LUT4 LUT__5750 (.I0(\sol_motor[7] ), .I1(\sag_motor[7] ), .I2(n2428), 
            .I3(n2429), .O(n2430)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hcb2f */ ;
    defparam LUT__5750.LUTMASK = 16'hcb2f;
    EFX_LUT4 LUT__5751 (.I0(n2429), .I1(\sag_motor[7] ), .I2(\sag_motor[8] ), 
            .O(n2431)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0707 */ ;
    defparam LUT__5751.LUTMASK = 16'h0707;
    EFX_LUT4 LUT__5752 (.I0(\sol_motor[9] ), .I1(\sag_motor[9] ), .O(n2432)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6666 */ ;
    defparam LUT__5752.LUTMASK = 16'h6666;
    EFX_LUT4 LUT__5753 (.I0(n2430), .I1(n2431), .I2(n2432), .O(n2433)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4141 */ ;
    defparam LUT__5753.LUTMASK = 16'h4141;
    EFX_LUT4 LUT__5754 (.I0(n2423), .I1(n2425), .I2(n2427), .I3(n2433), 
            .O(n2434)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf400 */ ;
    defparam LUT__5754.LUTMASK = 16'hf400;
    EFX_LUT4 LUT__5755 (.I0(\sag_motor[9] ), .I1(n2431), .I2(\sag_motor[10] ), 
            .O(n2435)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb4b4 */ ;
    defparam LUT__5755.LUTMASK = 16'hb4b4;
    EFX_LUT4 LUT__5756 (.I0(\sol_motor[9] ), .I1(\sol_motor[8] ), .I2(\sag_motor[9] ), 
            .I3(\sag_motor[8] ), .O(n2436)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8eaf */ ;
    defparam LUT__5756.LUTMASK = 16'h8eaf;
    EFX_LUT4 LUT__5757 (.I0(\sol_motor[8] ), .I1(\sol_motor[9] ), .I2(\sag_motor[9] ), 
            .I3(\sag_motor[8] ), .O(n2437)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0017 */ ;
    defparam LUT__5757.LUTMASK = 16'h0017;
    EFX_LUT4 LUT__5758 (.I0(n2436), .I1(n2437), .I2(\sag_motor[7] ), .I3(n2429), 
            .O(n2438)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h5ccc */ ;
    defparam LUT__5758.LUTMASK = 16'h5ccc;
    EFX_LUT4 LUT__5759 (.I0(\sol_motor[9] ), .I1(\sag_motor[9] ), .I2(\sag_motor[8] ), 
            .I3(n2438), .O(n2439)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00bf */ ;
    defparam LUT__5759.LUTMASK = 16'h00bf;
    EFX_LUT4 LUT__5760 (.I0(n2435), .I1(\sol_motor[10] ), .I2(n2439), 
            .O(n2440)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd0d0 */ ;
    defparam LUT__5760.LUTMASK = 16'hd0d0;
    EFX_LUT4 LUT__5761 (.I0(n2429), .I1(\sag_motor[7] ), .I2(\sag_motor[8] ), 
            .I3(n2288), .O(n2441)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0700 */ ;
    defparam LUT__5761.LUTMASK = 16'h0700;
    EFX_LUT4 LUT__5762 (.I0(\sag_motor[11] ), .I1(n2441), .I2(\sol_motor[11] ), 
            .O(n2442)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h9090 */ ;
    defparam LUT__5762.LUTMASK = 16'h9090;
    EFX_LUT4 LUT__5763 (.I0(n2435), .I1(\sol_motor[10] ), .I2(n2442), 
            .O(n2443)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b0b */ ;
    defparam LUT__5763.LUTMASK = 16'h0b0b;
    EFX_LUT4 LUT__5764 (.I0(\sol_motor[12] ), .I1(\sag_motor[12] ), .O(n2444)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6666 */ ;
    defparam LUT__5764.LUTMASK = 16'h6666;
    EFX_LUT4 LUT__5765 (.I0(\sol_motor[11] ), .I1(\sag_motor[11] ), .I2(n2444), 
            .I3(n2441), .O(n2445)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd3f4 */ ;
    defparam LUT__5765.LUTMASK = 16'hd3f4;
    EFX_LUT4 LUT__5766 (.I0(n2434), .I1(n2440), .I2(n2443), .I3(n2445), 
            .O(n2446)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h004f */ ;
    defparam LUT__5766.LUTMASK = 16'h004f;
    EFX_LUT4 LUT__5767 (.I0(\sag_motor[11] ), .I1(n2441), .O(n2447)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5767.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5768 (.I0(\sol_motor[13] ), .I1(\sag_motor[13] ), .O(n2448)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6666 */ ;
    defparam LUT__5768.LUTMASK = 16'h6666;
    EFX_LUT4 LUT__5769 (.I0(\sol_motor[12] ), .I1(\sag_motor[12] ), .I2(n2447), 
            .I3(n2448), .O(n2449)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hcfb2 */ ;
    defparam LUT__5769.LUTMASK = 16'hcfb2;
    EFX_LUT4 LUT__5770 (.I0(\sag_motor[9] ), .I1(\sag_motor[10] ), .I2(\sag_motor[11] ), 
            .I3(\sag_motor[12] ), .O(n2450)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5770.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5771 (.I0(n2429), .I1(\sag_motor[7] ), .I2(\sag_motor[8] ), 
            .I3(n2450), .O(n2451)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0700 */ ;
    defparam LUT__5771.LUTMASK = 16'h0700;
    EFX_LUT4 LUT__5772 (.I0(\sol_motor[14] ), .I1(\sag_motor[14] ), .I2(\sag_motor[13] ), 
            .I3(n2451), .O(n2452)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd4dd */ ;
    defparam LUT__5772.LUTMASK = 16'hd4dd;
    EFX_LUT4 LUT__5773 (.I0(\sol_motor[15] ), .I1(n2452), .I2(\sag_motor[15] ), 
            .O(n2453)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7171 */ ;
    defparam LUT__5773.LUTMASK = 16'h7171;
    EFX_LUT4 LUT__5774 (.I0(n2449), .I1(n2453), .I2(\u_lamba/y_15hz ), 
            .O(n2454)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5774.LUTMASK = 16'h1010;
    EFX_LUT4 LUT__5775 (.I0(\sag_motor[13] ), .I1(n2451), .I2(\sol_motor[14] ), 
            .I3(\sag_motor[14] ), .O(n2455)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b04 */ ;
    defparam LUT__5775.LUTMASK = 16'h0b04;
    EFX_LUT4 LUT__5776 (.I0(\sol_motor[13] ), .I1(\sag_motor[13] ), .I2(n2451), 
            .I3(n2455), .O(n2456)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00eb */ ;
    defparam LUT__5776.LUTMASK = 16'h00eb;
    EFX_LUT4 LUT__5777 (.I0(\sag_motor[13] ), .I1(\sag_motor[14] ), .I2(n2451), 
            .O(n2457)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5777.LUTMASK = 16'h1010;
    EFX_LUT4 LUT__5778 (.I0(\mod[0] ), .I1(\mod[1] ), .O(\u_lamba/equal_73/n3 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'heeee */ ;
    defparam LUT__5778.LUTMASK = 16'heeee;
    EFX_LUT4 LUT__5779 (.I0(\sag_motor[15] ), .I1(n2457), .I2(\sol_motor[15] ), 
            .I3(\u_lamba/equal_73/n3 ), .O(n2458)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hef00 */ ;
    defparam LUT__5779.LUTMASK = 16'hef00;
    EFX_LUT4 LUT__5780 (.I0(n2453), .I1(n2456), .I2(n2458), .I3(\u_lamba/y_15hz ), 
            .O(n2459)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1f00 */ ;
    defparam LUT__5780.LUTMASK = 16'h1f00;
    EFX_LUT4 LUT__5781 (.I0(n2446), .I1(n2454), .I2(n2459), .O(\u_lamba/n541 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf4f4 */ ;
    defparam LUT__5781.LUTMASK = 16'hf4f4;
    EFX_LUT4 LUT__5782 (.I0(\sol_motor[3] ), .I1(\sol_motor[4] ), .I2(\sag_motor[5] ), 
            .I3(\sol_motor[5] ), .O(n2460)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0e01 */ ;
    defparam LUT__5782.LUTMASK = 16'h0e01;
    EFX_LUT4 LUT__5783 (.I0(\sag_motor[4] ), .I1(\sol_motor[3] ), .I2(\sol_motor[4] ), 
            .I3(n2460), .O(n2461)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00be */ ;
    defparam LUT__5783.LUTMASK = 16'h00be;
    EFX_LUT4 LUT__5784 (.I0(\sol_motor[1] ), .I1(\sag_motor[1] ), .I2(\sag_motor[0] ), 
            .I3(\sol_motor[0] ), .O(n2462)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd4dd */ ;
    defparam LUT__5784.LUTMASK = 16'hd4dd;
    EFX_LUT4 LUT__5785 (.I0(\sol_motor[2] ), .I1(\sag_motor[2] ), .I2(n2462), 
            .O(n2463)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h2b2b */ ;
    defparam LUT__5785.LUTMASK = 16'h2b2b;
    EFX_LUT4 LUT__5786 (.I0(\sol_motor[3] ), .I1(\sol_motor[4] ), .I2(\sag_motor[4] ), 
            .O(n2464)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h6060 */ ;
    defparam LUT__5786.LUTMASK = 16'h6060;
    EFX_LUT4 LUT__5787 (.I0(\sol_motor[3] ), .I1(\sag_motor[3] ), .I2(n2463), 
            .I3(n2464), .O(n2465)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0071 */ ;
    defparam LUT__5787.LUTMASK = 16'h0071;
    EFX_LUT4 LUT__5788 (.I0(n2426), .I1(\sol_motor[6] ), .I2(\sag_motor[6] ), 
            .I3(n2229), .O(n2466)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbee7 */ ;
    defparam LUT__5788.LUTMASK = 16'hbee7;
    EFX_LUT4 LUT__5789 (.I0(n2229), .I1(n2230), .O(n2467)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5789.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5790 (.I0(\sol_motor[3] ), .I1(\sol_motor[4] ), .I2(\sol_motor[5] ), 
            .I3(\sag_motor[5] ), .O(n2468)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1e00 */ ;
    defparam LUT__5790.LUTMASK = 16'h1e00;
    EFX_LUT4 LUT__5791 (.I0(\sag_motor[8] ), .I1(\sol_motor[8] ), .I2(n2467), 
            .I3(n2468), .O(n2469)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h00d7 */ ;
    defparam LUT__5791.LUTMASK = 16'h00d7;
    EFX_LUT4 LUT__5792 (.I0(n2465), .I1(n2461), .I2(n2466), .I3(n2469), 
            .O(n2470)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b00 */ ;
    defparam LUT__5792.LUTMASK = 16'h0b00;
    EFX_LUT4 LUT__5793 (.I0(\sag_motor[7] ), .I1(\sol_motor[7] ), .I2(\sol_motor[6] ), 
            .I3(n2229), .O(n2471)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd41d */ ;
    defparam LUT__5793.LUTMASK = 16'hd41d;
    EFX_LUT4 LUT__5794 (.I0(\sag_motor[8] ), .I1(\sol_motor[8] ), .I2(n2471), 
            .O(n2472)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7070 */ ;
    defparam LUT__5794.LUTMASK = 16'h7070;
    EFX_LUT4 LUT__5795 (.I0(\sag_motor[8] ), .I1(\sol_motor[8] ), .I2(n2467), 
            .I3(n2432), .O(n2473)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hfd43 */ ;
    defparam LUT__5795.LUTMASK = 16'hfd43;
    EFX_LUT4 LUT__5796 (.I0(n2472), .I1(n2466), .I2(n2473), .O(n2474)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0707 */ ;
    defparam LUT__5796.LUTMASK = 16'h0707;
    EFX_LUT4 LUT__5797 (.I0(n2230), .I1(n2229), .I2(\sol_motor[8] ), .O(n2475)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0d0d */ ;
    defparam LUT__5797.LUTMASK = 16'h0d0d;
    EFX_LUT4 LUT__5798 (.I0(\sol_motor[9] ), .I1(n2475), .I2(\sol_motor[10] ), 
            .O(n2476)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb4b4 */ ;
    defparam LUT__5798.LUTMASK = 16'hb4b4;
    EFX_LUT4 LUT__5799 (.I0(\sol_motor[9] ), .I1(n2475), .I2(\sag_motor[9] ), 
            .O(n2477)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h9090 */ ;
    defparam LUT__5799.LUTMASK = 16'h9090;
    EFX_LUT4 LUT__5800 (.I0(n2476), .I1(\sag_motor[10] ), .I2(n2477), 
            .O(n2478)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b0b */ ;
    defparam LUT__5800.LUTMASK = 16'h0b0b;
    EFX_LUT4 LUT__5801 (.I0(n2230), .I1(n2229), .I2(n2231), .O(n2479)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd0d0 */ ;
    defparam LUT__5801.LUTMASK = 16'hd0d0;
    EFX_LUT4 LUT__5802 (.I0(\sol_motor[11] ), .I1(n2479), .I2(\sag_motor[12] ), 
            .I3(\sol_motor[12] ), .O(n2480)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0b04 */ ;
    defparam LUT__5802.LUTMASK = 16'h0b04;
    EFX_LUT4 LUT__5803 (.I0(\sag_motor[11] ), .I1(\sol_motor[11] ), .I2(n2479), 
            .O(n2481)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1414 */ ;
    defparam LUT__5803.LUTMASK = 16'h1414;
    EFX_LUT4 LUT__5804 (.I0(n2476), .I1(\sag_motor[10] ), .I2(n2480), 
            .I3(n2481), .O(n2482)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h000d */ ;
    defparam LUT__5804.LUTMASK = 16'h000d;
    EFX_LUT4 LUT__5805 (.I0(n2470), .I1(n2474), .I2(n2478), .I3(n2482), 
            .O(n2483)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4f00 */ ;
    defparam LUT__5805.LUTMASK = 16'h4f00;
    EFX_LUT4 LUT__5806 (.I0(\sag_motor[11] ), .I1(\sol_motor[11] ), .I2(n2479), 
            .I3(n2444), .O(n2484)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hcfb2 */ ;
    defparam LUT__5806.LUTMASK = 16'hcfb2;
    EFX_LUT4 LUT__5807 (.I0(n2480), .I1(n2484), .I2(n2233), .I3(n2448), 
            .O(n2485)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb00b */ ;
    defparam LUT__5807.LUTMASK = 16'hb00b;
    EFX_LUT4 LUT__5808 (.I0(n2234), .I1(\sol_motor[14] ), .I2(\sol_motor[15] ), 
            .I3(\sag_motor[15] ), .O(n2486)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0d00 */ ;
    defparam LUT__5808.LUTMASK = 16'h0d00;
    EFX_LUT4 LUT__5809 (.I0(\sag_motor[13] ), .I1(\sol_motor[13] ), .I2(n2233), 
            .O(n2487)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1414 */ ;
    defparam LUT__5809.LUTMASK = 16'h1414;
    EFX_LUT4 LUT__5810 (.I0(\sag_motor[14] ), .I1(\sol_motor[14] ), .I2(n2234), 
            .O(n2488)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1414 */ ;
    defparam LUT__5810.LUTMASK = 16'h1414;
    EFX_LUT4 LUT__5811 (.I0(n2486), .I1(n2487), .I2(n2488), .I3(\u_lamba/equal_73/n3 ), 
            .O(n2489)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5811.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5812 (.I0(\sol_motor[14] ), .I1(\sol_motor[13] ), .I2(\sag_motor[14] ), 
            .I3(n2233), .O(n2490)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8eaf */ ;
    defparam LUT__5812.LUTMASK = 16'h8eaf;
    EFX_LUT4 LUT__5813 (.I0(\sol_motor[15] ), .I1(\sag_motor[15] ), .I2(n2490), 
            .O(n2491)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hd4d4 */ ;
    defparam LUT__5813.LUTMASK = 16'hd4d4;
    EFX_LUT4 LUT__5814 (.I0(n2491), .I1(\u_lamba/equal_73/n3 ), .I2(\u_lamba/y_15hz ), 
            .O(n2492)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb0b0 */ ;
    defparam LUT__5814.LUTMASK = 16'hb0b0;
    EFX_LUT4 LUT__5815 (.I0(n2483), .I1(n2485), .I2(n2489), .I3(n2492), 
            .O(\u_lamba/n544 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4f00 */ ;
    defparam LUT__5815.LUTMASK = 16'h4f00;
    EFX_LUT4 LUT__5816 (.I0(n2238), .I1(n2290), .O(\u_lamba/duruyor )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5816.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5817 (.I0(\u_lamba/duruyor ), .I1(n2363), .O(\u_lamba/n546 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hbbbb */ ;
    defparam LUT__5817.LUTMASK = 16'hbbbb;
    EFX_LUT4 LUT__5818 (.I0(\sol_motor[15] ), .I1(\sag_motor[15] ), .O(\u_lamba/geri )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h8888 */ ;
    defparam LUT__5818.LUTMASK = 16'h8888;
    EFX_LUT4 LUT__5819 (.I0(n2355), .I1(\u_lamba/n119 ), .O(\u_lamba/n129 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5819.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5820 (.I0(n2355), .I1(\u_lamba/n118 ), .O(\u_lamba/n128 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5820.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5821 (.I0(n2355), .I1(\u_lamba/n116 ), .O(\u_lamba/n126 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5821.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5822 (.I0(n2355), .I1(\u_lamba/n115 ), .O(\u_lamba/n125 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5822.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5823 (.I0(n2355), .I1(\u_lamba/n114 ), .O(\u_lamba/n124 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5823.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5824 (.I0(n2355), .I1(\u_lamba/n113 ), .O(\u_lamba/n123 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5824.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5825 (.I0(n2355), .I1(\u_lamba/n112 ), .O(\u_lamba/n122 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5825.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5826 (.I0(n2352), .I1(\u_lamba/n143 ), .O(\u_lamba/n153 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5826.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5827 (.I0(n2352), .I1(\u_lamba/n142 ), .O(\u_lamba/n152 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5827.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5828 (.I0(n2352), .I1(\u_lamba/n141 ), .O(\u_lamba/n151 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5828.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5829 (.I0(n2352), .I1(\u_lamba/n140 ), .O(\u_lamba/n150 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5829.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5830 (.I0(n2352), .I1(\u_lamba/n139 ), .O(\u_lamba/n149 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5830.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5831 (.I0(n2352), .I1(\u_lamba/n138 ), .O(\u_lamba/n148 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5831.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5832 (.I0(n2358), .I1(\u_lamba/n167 ), .O(\u_lamba/n177 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5832.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5833 (.I0(n2358), .I1(\u_lamba/n166 ), .O(\u_lamba/n176 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5833.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5834 (.I0(n2358), .I1(\u_lamba/n165 ), .O(\u_lamba/n175 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5834.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5835 (.I0(n2358), .I1(\u_lamba/n162 ), .O(\u_lamba/n172 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5835.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5836 (.I0(n2358), .I1(\u_lamba/n160 ), .O(\u_lamba/n170 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h4444 */ ;
    defparam LUT__5836.LUTMASK = 16'h4444;
    EFX_LUT4 LUT__5837 (.I0(\u_lamba/toplam[16] ), .I1(\u_lamba/toplam[0] ), 
            .I2(\u_lamba/toplam[1] ), .O(\u_lamba/buyukluk[1] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7878 */ ;
    defparam LUT__5837.LUTMASK = 16'h7878;
    EFX_LUT4 LUT__5838 (.I0(n2388), .I1(\u_lamba/toplam[16] ), .I2(\u_lamba/toplam[14] ), 
            .O(\u_lamba/buyukluk[14] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb4b4 */ ;
    defparam LUT__5838.LUTMASK = 16'hb4b4;
    EFX_LUT4 LUT__5839 (.I0(n2391), .I1(\u_lamba/toplam[16] ), .I2(\u_lamba/toplam[15] ), 
            .O(\u_lamba/buyukluk[15] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hb4b4 */ ;
    defparam LUT__5839.LUTMASK = 16'hb4b4;
    EFX_LUT4 LUT__5840 (.I0(\u_lamba/n428 ), .I1(n2413), .I2(n2414), .O(n2493)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5840.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5841 (.I0(n2405), .I1(n2381), .I2(n2410), .I3(n2493), 
            .O(\u_lamba/n462 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf2ff */ ;
    defparam LUT__5841.LUTMASK = 16'hf2ff;
    EFX_LUT4 LUT__5842 (.I0(\u_lamba/n413 ), .I1(n2413), .I2(n2414), .I3(\por_say[20] ), 
            .O(n2494)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0100 */ ;
    defparam LUT__5842.LUTMASK = 16'h0100;
    EFX_LUT4 LUT__5843 (.I0(n2405), .I1(n2381), .I2(n2410), .I3(n2494), 
            .O(ceg_net52)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0d00 */ ;
    defparam LUT__5843.LUTMASK = 16'h0d00;
    EFX_LUT4 LUT__5844 (.I0(\u_lamba/n426 ), .I1(n2413), .I2(n2414), .O(n2495)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5844.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5845 (.I0(n2405), .I1(n2381), .I2(n2410), .I3(n2495), 
            .O(\u_lamba/n460 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf2ff */ ;
    defparam LUT__5845.LUTMASK = 16'hf2ff;
    EFX_LUT4 LUT__5846 (.I0(\u_lamba/n425 ), .I1(n2413), .I2(n2414), .O(n2496)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5846.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5847 (.I0(n2405), .I1(n2381), .I2(n2410), .I3(n2496), 
            .O(\u_lamba/n459 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf2ff */ ;
    defparam LUT__5847.LUTMASK = 16'hf2ff;
    EFX_LUT4 LUT__5848 (.I0(\u_lamba/n424 ), .I1(n2413), .I2(n2414), .O(n2497)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5848.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5849 (.I0(n2405), .I1(n2381), .I2(n2410), .I3(n2497), 
            .O(\u_lamba/n458 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf2ff */ ;
    defparam LUT__5849.LUTMASK = 16'hf2ff;
    EFX_LUT4 LUT__5850 (.I0(\u_lamba/n423 ), .I1(n2413), .I2(n2414), .O(n2498)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5850.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5851 (.I0(n2405), .I1(n2381), .I2(n2410), .I3(n2498), 
            .O(\u_lamba/n457 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf2ff */ ;
    defparam LUT__5851.LUTMASK = 16'hf2ff;
    EFX_LUT4 LUT__5852 (.I0(\u_lamba/n422 ), .I1(n2413), .I2(n2414), .O(n2499)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0101 */ ;
    defparam LUT__5852.LUTMASK = 16'h0101;
    EFX_LUT4 LUT__5853 (.I0(n2405), .I1(n2381), .I2(n2410), .I3(n2499), 
            .O(\u_lamba/n456 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'hf2ff */ ;
    defparam LUT__5853.LUTMASK = 16'hf2ff;
    EFX_LUT4 LUT__5854 (.I0(baglanti_var), .I1(\u_lamba/y_4hz ), .O(\u_lamba/n536 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'heeee */ ;
    defparam LUT__5854.LUTMASK = 16'heeee;
    EFX_LUT4 LUT__5855 (.I0(\por_say[20] ), .I1(\u_lamba/equal_3/n63 ), 
            .O(\u_lamba/n6 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h7777 */ ;
    defparam LUT__5855.LUTMASK = 16'h7777;
    EFX_LUT4 LUT__5858 (.I0(\hiz_kademe[0] ), .O(\kademe_carpan[6] )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h5555, EFX_ATTRIBUTE_INSTANCE__IS_LUT_SOP_INF_INV=TRUE */ ;
    defparam LUT__5858.LUTMASK = 16'h5555;
    EFX_LUT4 LUT__5859 (.I0(\u_kumanda/x_reg[11] ), .O(\u_kumanda/u_map_x/n249 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h5555, EFX_ATTRIBUTE_INSTANCE__IS_LUT_SOP_INF_INV=TRUE */ ;
    defparam LUT__5859.LUTMASK = 16'h5555;
    EFX_LUT4 LUT__5874 (.I0(\u_kumanda/y_reg[11] ), .O(\u_kumanda/u_map_y/n249 )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h5555, EFX_ATTRIBUTE_INSTANCE__IS_LUT_SOP_INF_INV=TRUE */ ;
    defparam LUT__5874.LUTMASK = 16'h5555;
    EFX_LUT4 LUT__5074 (.I0(\pwm_sayac[2] ), .I1(\pwm_sayac[3] ), .I2(\pwm_sayac[4] ), 
            .I3(\pwm_sayac[5] ), .O(n2064)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h0001 */ ;
    defparam LUT__5074.LUTMASK = 16'h0001;
    EFX_LUT4 LUT__5075 (.I0(\pwm_sayac[9] ), .I1(\pwm_sayac[10] ), .I2(n2064), 
            .O(n2065)) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_LUT4, LUTMASK=16'h1010 */ ;
    defparam LUT__5075.LUTMASK = 16'h1010;
    EFX_FF \sol_hiz[2]~FF_brt_9  (.D(\u_secici/u_mixer/sol_ham[2] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\sol_hiz[2]~FF_brt_9_q )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0, INIT_VALUE=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[2]~FF_brt_9 .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[2]~FF_brt_9 .CE_POLARITY = 1'b1;
    defparam \sol_hiz[2]~FF_brt_9 .SR_POLARITY = 1'b0;
    defparam \sol_hiz[2]~FF_brt_9 .D_POLARITY = 1'b1;
    defparam \sol_hiz[2]~FF_brt_9 .SR_SYNC = 1'b1;
    defparam \sol_hiz[2]~FF_brt_9 .SR_VALUE = 1'b0;
    defparam \sol_hiz[2]~FF_brt_9 .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[1]~FF_brt_8  (.D(\u_secici/u_mixer/sol_ham[1] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\sol_hiz[1]~FF_brt_8_q )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0, INIT_VALUE=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[1]~FF_brt_8 .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[1]~FF_brt_8 .CE_POLARITY = 1'b1;
    defparam \sol_hiz[1]~FF_brt_8 .SR_POLARITY = 1'b0;
    defparam \sol_hiz[1]~FF_brt_8 .D_POLARITY = 1'b1;
    defparam \sol_hiz[1]~FF_brt_8 .SR_SYNC = 1'b1;
    defparam \sol_hiz[1]~FF_brt_8 .SR_VALUE = 1'b0;
    defparam \sol_hiz[1]~FF_brt_8 .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[0]~FF_brt_7  (.D(\u_secici/u_mixer/sol_ham[0] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\sol_hiz[0]~FF_brt_7_q )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0, INIT_VALUE=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[0]~FF_brt_7 .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[0]~FF_brt_7 .CE_POLARITY = 1'b1;
    defparam \sol_hiz[0]~FF_brt_7 .SR_POLARITY = 1'b0;
    defparam \sol_hiz[0]~FF_brt_7 .D_POLARITY = 1'b1;
    defparam \sol_hiz[0]~FF_brt_7 .SR_SYNC = 1'b1;
    defparam \sol_hiz[0]~FF_brt_7 .SR_VALUE = 1'b0;
    defparam \sol_hiz[0]~FF_brt_7 .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[2]~FF_brt_6  (.D(\u_secici/u_mixer/sag_ham[2] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\sag_hiz[2]~FF_brt_6_q )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0, INIT_VALUE=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[2]~FF_brt_6 .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[2]~FF_brt_6 .CE_POLARITY = 1'b1;
    defparam \sag_hiz[2]~FF_brt_6 .SR_POLARITY = 1'b0;
    defparam \sag_hiz[2]~FF_brt_6 .D_POLARITY = 1'b1;
    defparam \sag_hiz[2]~FF_brt_6 .SR_SYNC = 1'b1;
    defparam \sag_hiz[2]~FF_brt_6 .SR_VALUE = 1'b0;
    defparam \sag_hiz[2]~FF_brt_6 .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[1]~FF_brt_5  (.D(\u_secici/u_mixer/sag_ham[1] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\sag_hiz[1]~FF_brt_5_q )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0, INIT_VALUE=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[1]~FF_brt_5 .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[1]~FF_brt_5 .CE_POLARITY = 1'b1;
    defparam \sag_hiz[1]~FF_brt_5 .SR_POLARITY = 1'b0;
    defparam \sag_hiz[1]~FF_brt_5 .D_POLARITY = 1'b1;
    defparam \sag_hiz[1]~FF_brt_5 .SR_SYNC = 1'b1;
    defparam \sag_hiz[1]~FF_brt_5 .SR_VALUE = 1'b0;
    defparam \sag_hiz[1]~FF_brt_5 .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[0]~FF_brt_4  (.D(\u_secici/u_mixer/sag_ham[0] ), .CE(1'b1), 
           .CLK(\clk_50~O ), .SR(\por_say[20] ), .Q(\sag_hiz[0]~FF_brt_4_q )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0, INIT_VALUE=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[0]~FF_brt_4 .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[0]~FF_brt_4 .CE_POLARITY = 1'b1;
    defparam \sag_hiz[0]~FF_brt_4 .SR_POLARITY = 1'b0;
    defparam \sag_hiz[0]~FF_brt_4 .D_POLARITY = 1'b1;
    defparam \sag_hiz[0]~FF_brt_4 .SR_SYNC = 1'b1;
    defparam \sag_hiz[0]~FF_brt_4 .SR_VALUE = 1'b0;
    defparam \sag_hiz[0]~FF_brt_4 .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[2]~FF_brt_3  (.D(n2223), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sol_hiz[2]~FF_brt_3_q )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[2]~FF_brt_3 .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[2]~FF_brt_3 .CE_POLARITY = 1'b1;
    defparam \sol_hiz[2]~FF_brt_3 .SR_POLARITY = 1'b0;
    defparam \sol_hiz[2]~FF_brt_3 .D_POLARITY = 1'b0;
    defparam \sol_hiz[2]~FF_brt_3 .SR_SYNC = 1'b1;
    defparam \sol_hiz[2]~FF_brt_3 .SR_VALUE = 1'b0;
    defparam \sol_hiz[2]~FF_brt_3 .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sol_hiz[1]~FF_brt_2  (.D(n2223), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sol_hiz[1]~FF_brt_2_q )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0, INIT_VALUE=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sol_hiz[1]~FF_brt_2 .CLK_POLARITY = 1'b1;
    defparam \sol_hiz[1]~FF_brt_2 .CE_POLARITY = 1'b1;
    defparam \sol_hiz[1]~FF_brt_2 .SR_POLARITY = 1'b0;
    defparam \sol_hiz[1]~FF_brt_2 .D_POLARITY = 1'b1;
    defparam \sol_hiz[1]~FF_brt_2 .SR_SYNC = 1'b1;
    defparam \sol_hiz[1]~FF_brt_2 .SR_VALUE = 1'b0;
    defparam \sol_hiz[1]~FF_brt_2 .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[2]~FF_brt_1  (.D(n2213), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sag_hiz[2]~FF_brt_1_q )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b0, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[2]~FF_brt_1 .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[2]~FF_brt_1 .CE_POLARITY = 1'b1;
    defparam \sag_hiz[2]~FF_brt_1 .SR_POLARITY = 1'b0;
    defparam \sag_hiz[2]~FF_brt_1 .D_POLARITY = 1'b0;
    defparam \sag_hiz[2]~FF_brt_1 .SR_SYNC = 1'b1;
    defparam \sag_hiz[2]~FF_brt_1 .SR_VALUE = 1'b0;
    defparam \sag_hiz[2]~FF_brt_1 .SR_SYNC_PRIORITY = 1'b1;
    EFX_FF \sag_hiz[0]~FF_brt_0  (.D(n2213), .CE(1'b1), .CLK(\clk_50~O ), 
           .SR(\por_say[20] ), .Q(\sag_hiz[0]~FF_brt_0_q )) /* verific EFX_ATTRIBUTE_CELL_NAME=EFX_FF, CLK_POLARITY=1'b1, D_POLARITY=1'b1, CE_POLARITY=1'b1, SR_SYNC=1'b1, SR_SYNC_PRIORITY=1'b1, SR_VALUE=1'b0, SR_POLARITY=1'b0, INIT_VALUE=1'b0 */ ;   // C:\Efinity\2024.1\project\fpga_arac\v2\rtl\surus_secici.v(84)
    defparam \sag_hiz[0]~FF_brt_0 .CLK_POLARITY = 1'b1;
    defparam \sag_hiz[0]~FF_brt_0 .CE_POLARITY = 1'b1;
    defparam \sag_hiz[0]~FF_brt_0 .SR_POLARITY = 1'b0;
    defparam \sag_hiz[0]~FF_brt_0 .D_POLARITY = 1'b1;
    defparam \sag_hiz[0]~FF_brt_0 .SR_SYNC = 1'b1;
    defparam \sag_hiz[0]~FF_brt_0 .SR_VALUE = 1'b0;
    defparam \sag_hiz[0]~FF_brt_0 .SR_SYNC_PRIORITY = 1'b1;
    
endmodule

//
// Verific Verilog Description of module EFX_FF_770e616c_0
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_FF_770e616c_1
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_FF_770e616c_2
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_FF_770e616c_3
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_FF_770e616c_4
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_FF_770e616c_5
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_FF_770e616c_6
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_FF_770e616c_7
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_FF_770e616c_8
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_GBUFCE_770e616c_0
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_ADD_770e616c_0
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_ADD_770e616c_1
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_MULT_770e616c_0
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_MULT_770e616c_1
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_0
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_1
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_2
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_3
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_4
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_5
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_6
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_7
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_8
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_9
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_10
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_11
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_12
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_13
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_14
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_15
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_16
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_17
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_18
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_19
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_20
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_21
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_22
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_23
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_24
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_25
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_26
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_27
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_28
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_29
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_30
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_31
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_32
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_33
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_34
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_35
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_36
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_37
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_38
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_39
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_40
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_41
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_42
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_43
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_44
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_45
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_46
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_47
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_48
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_49
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_50
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_51
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_52
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_53
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_54
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_55
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_56
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_57
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_58
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_59
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_60
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_61
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_62
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_63
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_64
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_65
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_66
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_67
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_68
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_69
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_70
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_71
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_72
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_73
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_74
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_75
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_76
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_77
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_78
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_79
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_80
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_81
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_82
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_83
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_84
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_85
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_86
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_87
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_88
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_89
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_90
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_91
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_92
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_93
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_94
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_95
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_96
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_97
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_98
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_99
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_100
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_101
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_102
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_103
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_104
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_105
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_106
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_107
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_108
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_109
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_110
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_111
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_112
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_113
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_114
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_115
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_116
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_117
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_118
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_119
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_120
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_121
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_122
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_123
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_124
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_125
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_126
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_127
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_128
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_129
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_130
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_131
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_132
// module not written out since it is a black box. 
//


//
// Verific Verilog Description of module EFX_LUT4_770e616c_133
// module not written out since it is a black box. 
//

