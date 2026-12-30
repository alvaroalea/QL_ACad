# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026 Alvaro Alea
# CAD.68K, for CP/M-68K on the Sinclair QL
#   make         build/cad.img, a CP/M disk for B:
#   make test    the tests, in the emulator of QL_CPM68K (which is built first)
# It needs QL_CPM68K, in ../QL_CPM68K or where CPM68K says (tools/cpm68k.py)
QLROM ?= $(HOME)/kicad/QL_Ordago/ref/Minerva_1.98a1.bin
export QLROM

.PHONY: all system test
.NOTPARALLEL:
all:
	python3 tools/build.py

# the boot disk and the emulator (CADPULL=0: its extras/cad is not used here)
system:
	d=$$(python3 tools/cpm68k.py) && $(MAKE) -C "$$d" CADPULL=0 all

test: system all
	python3 test/test_cad.py
