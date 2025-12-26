# -------------------------------------------------
# run.do ? QuestaSim script with code + functional coverage
# -------------------------------------------------

# 0) Create & map the work library
vlib work
vmap work work

# 1) Compile RTL with code coverage enabled
vlog -sv -cover bcefs \
     ece593_generator.sv \
     ece593_driver.sv \
     ece593_monitor.sv \
     ece593_scoreboard.sv \
     ece593_env.sv \
     ece593_test.sv \
     ece593_top.sv \
     ece_transcation.sv \
     ece593_top.sv

# 2) Compile the interface
vlog -sv ece593_interface.sv

# 3) Compile your UVC package & environment files
vlog -sv mac_pkg.sv

# 4) Compile the top-level TB
vlog -sv ece593_top.sv

# 5) Launch simulation with both code & functional coverage
vsim -coverage +access+rwc work.tb_ece593_mac -do {

  # Optional: open waveform window
  view wave
  add wave -recursive /*

  # Run the testbench to completion
  run -all

  # Save coverage data on exit
  coverage save covdata.ucdb -onexit

  # Generate RTL code coverage report (all code metrics)
  coverage report -codeAll -details -output code_coverage.rpt

  # Generate functional (covergroup) coverage report
  coverage report -cvg -details -output func_coverage.rpt
  coverage report -cvg -details -dump uncovered -output missing_bins.txt

  quit
}

