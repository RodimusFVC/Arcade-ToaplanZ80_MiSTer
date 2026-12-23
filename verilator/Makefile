# ToaplanZ80 full-board Verilator harness - build rules in common/harness.mk (synced from VerilatorMaster_MiSTer)
#   make && ./obj/Vboard_tb --set=<set> --frames=300 --snap=60   ->  out/*.ppm
#   (a missing ROM bundle is built automatically by build_rom.py from ../games/mame/)
RTL   = ../rtl
QIP_SRC = 1
QIP_EXCLUDE = ../Arcade-ToaplanZ80.sv
SIM_SRC = board_tb.sv common/ram_sim.sv common/ddr_rom_sim.sv
POOL_MODS = dpram_dc|rom_rows|t80sv[A-Za-z0-9_]*|ay8910sv[A-Za-z_]*|ym3526sv[A-Za-z_]*|mc68705p3|crtc6845sv[A-Za-z0-9_]*|tms320c10|toaplan_dsp|toaplan_scu|dsp_prog
include common/harness.mk
lint:
	$(V) --lint-only -Wall -Wno-fatal -Wno-DECLFILENAME -Wno-UNUSED -Wno-PINCONNECTEMPTY -Wno-PINMISSING -Wno-TIMESCALEMOD --top-module $(TOP) $(SRC)
.PHONY: lint
