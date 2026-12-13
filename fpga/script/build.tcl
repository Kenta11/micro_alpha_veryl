open_project vivado/MICRO-alpha.xpr

# The memories read the .coe files when they are generated.
foreach ip [get_ips {main_memory control_memory}] {
  reset_target all $ip
  generate_target all $ip
}

reset_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs [exec nproc]
wait_on_run impl_1

if {[get_property PROGRESS [get_runs impl_1]] != "100%"} {
  puts "ERROR: impl_1 failed"
  exit 1
}

quit
