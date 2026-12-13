# Post-route DRC and antenna ECO for the latest WPI180D layout.
# Run from Innovus with the working directory set to WPI180D/layout.

set layout_dir [file normalize [file join [file dirname [info script]] ..]]
set input_db [file join $layout_dir out final_route.db]
if {![file isdirectory $input_db]} {
  error "ECO input database not found: $input_db"
}

set stamp [clock format [clock seconds] -format "%Y%m%d_%H%M%S"]
set report_dir [file join $layout_dir reports "eco_$stamp"]
set output_db [file join $layout_dir out "eco_route_$stamp.db"]
file mkdir $report_dir

read_db $input_db

# The previous run inserted diodes from .nano_eco_diode.list13 already.
# Let NanoRoute address any remaining antenna violations and create additional
# diodes only where its antenna checker still requires them.
set_db route_design_with_eco true
set_db route_design_detail_fix_antenna true
set_db route_design_antenna_cell_name ANTENNABWP7T
set_db route_design_antenna_diode_insertion true
route_design
set_db route_design_with_eco false

# add_fillers ran after routing in the source flow. Repair filler-related
# spacing first, then let ECO routing attempt the remaining route DRCs.
route_eco -target -fix_filler_drc_with_patch_only -passive_fill -layer_range 2:6
route_eco -target -fix_drc -layer_range 2:6

check_antenna -out_file [file join $report_dir antenna_eco.rpt]
check_drc -out_file [file join $report_dir drc_eco.rpt]
check_connectivity -out_file [file join $report_dir connectivity_eco.rpt]
time_design -post_route -report_prefix eco_post_route -report_dir $report_dir

write_db $output_db
puts "ECO database written to $output_db"
puts "ECO reports written to $report_dir"
