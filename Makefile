TOP_TB = tb_top
SIM_OUT = sim.out
VCD = dump.vcd

IVERILOG = iverilog
VVP = vvp
GTKWAVE = gtkwave
VERILATOR = verilator

FILES = \
	rtl/pattern_gen.sv \
	sim/pattern_tb.sv

.PHONY: sim wave lint verilator clean

sim:
	$(IVERILOG) -g2012 -Wall -s $(TOP_TB) -o $(SIM_OUT) $(FILES)
	$(VVP) $(SIM_OUT)

wave: sim
	$(GTKWAVE) $(VCD)

lint:
	$(VERILATOR) --lint-only -Wall --timing --top-module $(TOP_TB) $(FILES)

verilator:
	$(VERILATOR) --binary --timing --trace -Wall --top-module $(TOP_TB) $(FILES)
	./obj_dir/V$(TOP_TB)

clean:
	rm -rf $(SIM_OUT) dump.vcd dump.fst obj_dir