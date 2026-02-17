SIM ?= vcs
TOP = ahb_vip_tb
FILES = `cat testbench.f`

.PHONY: all vcs vsim clean

all: $(SIM)

vcs:
	vcs -sverilog +v2k -timescale=1ns/1ps -ntb -l vcs.log $(FILES) testbench.sv && ./simv | tee simv.log

vsim:
\tvlib work || true
\tvlog -sv $(FILES) testbench.sv
\tvsim -c -do "run -all"

clean:
\trm -rf csrc simv ucli.key waveform.vcd vcs.log simv.log
