# risc-v-cpu

A RISC-V CPU written in SystemVerilog, with single-cycle and multi-cycle designs.

## Layout

```
src/            design sources
  common/       shared blocks (adders, flip-flops, muxes, memory, imm_gen)
  single-cycle/ single-cycle ALU, control, register file
tb/             testbenches
  common/
  single-cycle/
  multi-cycle/
build/          compiled simulation images (generated)
waves/          waveform dumps (generated)
filelist-*.f    source lists used by the makefile
```

## Requirements

- `iverilog-gcc` and `vvp-gcc` (Icarus Verilog; the names are set in the `makefile`)
- `gtkwave`

## Usage

Run everything from the repo root.

```sh
# compile, run and open the waveform
make TB=tb/common/alu_8b_tb.sv

# or one step at a time
make compile TB=tb/common/alu_8b_tb.sv
make run
make wave

# CPU testbenches
make TB=tb/single-cycle/cpu_tb.sv
make TB=tb/multi-cycle/cpu_tb.sv CPU=multi

# remove build/ and waves/
make clean
```

`TB` is the testbench file to compile. `CPU` selects the source list,
`filelist-single.f` or `filelist-multi.f`, and defaults to `single`.

The compiled image is `build/tb.out` and the waveform is `waves/tb.vcd`. Both
are overwritten by each run.

## Adding files

New source files in `src/` must be added to the filelist that should compile
them.
