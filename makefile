CPU ?= single
FILELIST = ./filelist-$(CPU).f
BUILD = ./build
WAVES = ./waves
OUT = $(BUILD)/tb.out

COMPILER=iverilog-gcc
VVP=vvp-gcc

all: compile run wave

compile:
ifndef TB
	$(error TB not set. \
usage: make TB=tb.sv [CPU=single|multi])
endif

	mkdir -p $(BUILD) $(WAVES)
	$(COMPILER) -Wall -g2012 -f $(FILELIST) $(TB) -o $(OUT)

run:
	mkdir -p $(WAVES)
	$(VVP) $(OUT)

wave:
	gtkwave $(WAVES)/tb.vcd

clean:
	rm -rf $(BUILD) $(WAVES)

.PHONY: all compile run wave clean
