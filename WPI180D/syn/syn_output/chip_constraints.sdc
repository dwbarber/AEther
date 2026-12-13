# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.19-s055_1 on Sat Dec 12 22:00:06 EST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design chip

create_clock -name "clk_core" -period 20.0 -waveform {0.0 10.0} [get_ports top_0]
create_clock -name "clk_pix" -period 39.75 -waveform {0.0 19.875} [get_ports top_4]
set_false_path -from [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[6]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[5]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[5]}] ] -to [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[6]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[5]}] ] -hold
set_false_path -from [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[5]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[6]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[5]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[0]}] ] -to [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[6]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[5]}] ] -hold
set_false_path -from [get_clocks clk_core] -to [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_ctl_sync_meta_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_ctl_sync_meta_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_ctl_sync_meta_reg[2]}] ] -hold
set_false_path -from [get_clocks clk_pix] -to [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_ur_sync_u_sync_meta_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_frame_sync_u_sync_meta_reg[0]}] ] -hold
set_false_path -from [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[5]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[6]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[7]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[8]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[9]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[10]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[11]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[12]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[13]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[14]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[15]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[16]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[17]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[18]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[19]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[20]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[21]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[22]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[23]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[24]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[25]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[26]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[27]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[28]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[29]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[30]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[31]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[32]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[33]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[34]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[35]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[36]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[37]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[38]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[39]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[40]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[41]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[42]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[43]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[44]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[45]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[46]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[47]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[48]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[49]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[50]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[51]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[52]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[53]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[54]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[55]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[56]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[57]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[58]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[59]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[60]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[61]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[62]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[63]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[64]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[65]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[66]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[67]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[68]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[69]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[70]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[71]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[72]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[73]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[74]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[75]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[76]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[77]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[78]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[79]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[80]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[81]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[82]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[83]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[84]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[85]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[86]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[87]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[88]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[89]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[90]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[91]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[92]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[93]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[94]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_pal_pal_reg[95]}] ] -to [get_clocks clk_pix]
set_max_delay 19 -from [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[6]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wgray_reg[5]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_wbin_reg[5]}] ] -to [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[6]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_w2r_meta_reg[5]}] ] -ignore_clock_latency
set_max_delay 19 -from [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[5]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[6]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rgray_reg[5]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_rbin_reg[0]}] ] -to [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[6]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[2]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[3]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[4]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_fifo_u_r2w_meta_reg[5]}] ] -ignore_clock_latency
set_max_delay 19 -from [get_clocks clk_core] -to [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_ctl_sync_meta_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_ctl_sync_meta_reg[1]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_ctl_sync_meta_reg[2]}] ] -ignore_clock_latency
set_max_delay 19 -from [get_clocks clk_pix] -to [list \
  [get_cells {u_core_u_top_u_core_u_disp_u_ur_sync_u_sync_meta_reg[0]}]  \
  [get_cells {u_core_u_top_u_core_u_disp_u_frame_sync_u_sync_meta_reg[0]}] ] -ignore_clock_latency
set_clock_groups -name "clock_groups_clk_core_to_clk_pix" -asynchronous -group [get_clocks clk_core] -group [get_clocks clk_pix]
set_clock_gating_check -setup 0.0 
set_dont_touch [get_cells IO_POC]
set_dont_touch [get_cells IO_VDDIO_bottom]
set_dont_touch [get_cells IO_VDDIO_left]
set_dont_touch [get_cells IO_VDDIO_right]
set_dont_touch [get_cells IO_VDDIO_top]
set_dont_touch [get_cells IO_VDD_bottom]
set_dont_touch [get_cells IO_VDD_left]
set_dont_touch [get_cells IO_VDD_right]
set_dont_touch [get_cells IO_VDD_top]
set_dont_touch [get_cells IO_VSSIO_bottom]
set_dont_touch [get_cells IO_VSSIO_left]
set_dont_touch [get_cells IO_VSSIO_right]
set_dont_touch [get_cells IO_VSSIO_top]
set_dont_touch [get_cells IO_VSS_bottom]
set_dont_touch [get_cells IO_VSS_left]
set_dont_touch [get_cells IO_VSS_right]
set_dont_touch [get_cells IO_VSS_top]
set_dont_touch [get_cells IO_bottom_0]
set_dont_touch [get_cells IO_bottom_1]
set_dont_touch [get_cells IO_bottom_2]
set_dont_touch [get_cells IO_bottom_3]
set_dont_touch [get_cells IO_bottom_4]
set_dont_touch [get_cells IO_bottom_5]
set_dont_touch [get_cells IO_bottom_6]
set_dont_touch [get_cells IO_bottom_7]
set_dont_touch [get_cells IO_bottom_8]
set_dont_touch [get_cells IO_bottom_9]
set_dont_touch [get_cells IO_bottom_10]
set_dont_touch [get_cells IO_left_0]
set_dont_touch [get_cells IO_left_1]
set_dont_touch [get_cells IO_left_2]
set_dont_touch [get_cells IO_left_3]
set_dont_touch [get_cells IO_left_4]
set_dont_touch [get_cells IO_left_5]
set_dont_touch [get_cells IO_left_6]
set_dont_touch [get_cells IO_left_7]
set_dont_touch [get_cells IO_left_8]
set_dont_touch [get_cells IO_left_9]
set_dont_touch [get_cells IO_left_10]
set_dont_touch [get_cells IO_left_11]
set_dont_touch [get_cells IO_right_0]
set_dont_touch [get_cells IO_right_1]
set_dont_touch [get_cells IO_right_2]
set_dont_touch [get_cells IO_right_3]
set_dont_touch [get_cells IO_right_4]
set_dont_touch [get_cells IO_right_5]
set_dont_touch [get_cells IO_right_6]
set_dont_touch [get_cells IO_right_7]
set_dont_touch [get_cells IO_right_8]
set_dont_touch [get_cells IO_right_9]
set_dont_touch [get_cells IO_right_10]
set_dont_touch [get_cells IO_right_11]
set_dont_touch [get_cells IO_top_0]
set_dont_touch [get_cells IO_top_1]
set_dont_touch [get_cells IO_top_2]
set_dont_touch [get_cells IO_top_3]
set_dont_touch [get_cells IO_top_4]
set_dont_touch [get_cells IO_top_5]
set_dont_touch [get_cells IO_top_6]
set_dont_touch [get_cells IO_top_7]
set_dont_touch [get_cells IO_top_8]
set_dont_touch [get_cells IO_top_9]
set_dont_touch [get_cells IO_top_10]
set_dont_touch [get_cells IO_top_11]
