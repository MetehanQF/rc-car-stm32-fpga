
// Efinity Top-level template
// Version: 2024.1.163
// Date: 2026-12-05 10:09

// Copyright (C) 2013 - 2024 Efinix Inc. All rights reserved.

// This file may be used as a starting point for Efinity synthesis top-level target.
// The port list here matches what is expected by Efinity constraint files generated
// by the Efinity Interface Designer.

// To use this:
//     #1)  Save this file with a different name to a different directory, where source files are kept.
//              Example: you may wish to save as v2.v
//     #2)  Add the newly saved file into Efinity project as design file
//     #3)  Edit the top level entity in Efinity project to:  v2
//     #4)  Insert design content.


module v2
(
  (* syn_peri_port = 0 *) input clk50_in,
  (* syn_peri_port = 0 *) input btn_ileri_n,
  (* syn_peri_port = 0 *) input btn_geri_n,
  (* syn_peri_port = 0 *) input btn_sol_n,
  (* syn_peri_port = 0 *) input btn_sag_n,
  (* syn_peri_port = 0 *) input btn_ek1_n,
  (* syn_peri_port = 0 *) input btn_ek2_n,
  (* syn_peri_port = 0 *) input uart_rx,
  (* syn_peri_port = 0 *) input clk_50,
  (* syn_peri_port = 0 *) output [3:0] led,
  (* syn_peri_port = 0 *) output buzzer,
  (* syn_peri_port = 0 *) output sol_rpwm,
  (* syn_peri_port = 0 *) output sol_lpwm,
  (* syn_peri_port = 0 *) output sag_rpwm,
  (* syn_peri_port = 0 *) output sag_lpwm,
  (* syn_peri_port = 0 *) output lamba_sol_sinyal,
  (* syn_peri_port = 0 *) output lamba_sag_sinyal,
  (* syn_peri_port = 0 *) output lamba_fren,
  (* syn_peri_port = 0 *) output lamba_geri,
  (* syn_peri_port = 0 *) output lamba_far
);


endmodule

