
export DV_HOME := $(realpath ../)

 
 
# ------------------------------------------------------------
# Run (compile + simulate together)
# ------------------------------------------------------------
run:
	xrun -sv *.v *.v -access +rwc -l simulation.log
 
clean:
	rm -rf xrun* *.log *.history \
	       waves.shm \
	       *.vcd \
	       xcelium.d \
	       simvision* \
	       INCA_libs
