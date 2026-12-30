TOP := ics55_pvd
SCREEN := pvd_screen.py
CMP ?= ../ics55_ecos_cmp
-include local.mk
include $(CMP)/monitor.mk

.PHONY: control chain
digital: control
control:
	mkdir -p build
	$(IVERILOG) $(IVFLAGS) -g2012 -s control_tb -o build/control.vvp rtl/ics55_pvd_ctrl.sv tests/control_tb.sv
	$(VVP) build/control.vvp
	$(YOSYS) -q -p 'read_verilog -sv rtl/ics55_pvd_ctrl.sv; synth -top ics55_pvd_ctrl; check -assert'

.PHONY: thresholds replay
test: thresholds replay
replay: digital
	$(PYTHON) tests/replay.py
	$(IVERILOG) $(IVFLAGS) -g2012 -s replay_tb -o build/replay.vvp rtl/ics55_pvd_ctrl.sv tests/replay_tb.sv
	$(VVP) build/replay.vvp
thresholds: digital
	$(PYTHON) tests/thresholds.py

# Additional boundary diagnostic. Never replace the default VDD-only ERC evidence.
.PHONY: erc-review
erc-review: pv
	mkdir -p build/erc_review/build/physical
	cp build/physical/core.gds build/physical/core.cdl build/erc_review/build/physical/
	cd build/erc_review && POWER=vdd,ref bash $(abspath $(ANALOGLIB))/pv.sh

# Requires the BGR and VREF physical outputs in their sibling checkouts.
chain: package
	$(PYTHON) chain.py
	$(PYTHON) -m monitor_release chain
