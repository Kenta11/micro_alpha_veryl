open_project vivado/MICRO-alpha.xpr

set bitstream [glob -nocomplain [get_property DIRECTORY [get_runs impl_1]]/*.bit]
if {[llength $bitstream] != 1} {
  puts "ERROR: no bitstream, run make bitstream first"
  exit 1
}

open_hw_manager
connect_hw_server
open_hw_target

set device [lindex [get_hw_devices] 0]
set_property PROGRAM.FILE [lindex $bitstream 0] $device
program_hw_devices $device

close_hw_manager

quit
