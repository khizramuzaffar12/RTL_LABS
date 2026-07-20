#==========================================================
# Project : UART Memory Controller
# Simulator : Cadence Xcelium
#==========================================================

RUN_FILE = run.f
TCL_FILE = waves.tcl

all: clean run

run:
	xrun -64bit \
	     -sv \
	     -f $(RUN_FILE) \
	     -access +rwc \
	     -linedebug \
	     -input $(TCL_FILE)

wave:
	simvision waves.shm &

clean:
	rm -rf xcelium.d
	rm -rf waves.shm
	rm -rf *.log
	rm -rf *.history
	rm -rf *.key
	rm -rf *.diag
	rm -rf *.err
	rm -rf *.jou

.PHONY: all run wave clean