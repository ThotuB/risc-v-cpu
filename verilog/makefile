SRC := ./common/**/*.sv ./common/*.sv
OUT := tb.out

ifndef CPU
$(error CPU not set. usage: make CPU=<single-cycle/multi-cycle/pipelined>	)
endif

TB_DIR := ./$(CPU)

all: compile run wave

compile:
	iverilog -Wall -g2012 $(TB_DIR)/cpu.sv $(TB_DIR)/**/*.sv $(SRC) -o $(OUT)

run:
	vvp $(OUT)

wave:
	gtkwave tb.vcd
