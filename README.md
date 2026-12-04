# RTL + Verilator Practice

Small SystemVerilog designs, each with a C++ Verilator testbench, written while
learning a terminal-based RTL flow (lint → simulate → waveform → synthesis check)
as preparation for work on the [Vortex](https://github.com/vortexgpgpu/vortex) RISC-V GPGPU.

| # | Design | What it practices |
|---|---|---|
| 01 | `adder` | Parameterised registered adder, first Verilator testbench |
| 02 | `matrix_adder` | Element-wise matrix addition, packed/unpacked arrays |
| 03 | `matrix_scaler_mul` | Matrix × scalar (SystemVerilog + plain Verilog version) |
| 04 | `matrix_matrix_mul` | Matrix × matrix multiplication |
| 05 | `streaming_mac` | Streaming multiply-accumulate with `done` flag |
| 06 | `streaming_mac_fsm` | Same MAC, controlled by an explicit FSM |
| 07 | `fpu_removal_demo` | IEEE-754 multiplier behind a compile-time switch — a minimal model of removing an FPU via a macro and measuring the area saving in Yosys |

Folders 01–04 also contain a `synth_check/` wrapper used to confirm the design
synthesises in Yosys.

## Running a testbench

```bash
cd 01_adder
verilator --cc --exe --build --trace -Wall adder.sv tb_adder.cpp --top-module adder
./obj_dir/Vadder
gtkwave waveform.vcd   # if the testbench dumps a trace
```

FPU demo (lint with and without the FPU):

```bash
cd 07_fpu_removal_demo
verilator --lint-only -Wall fpu_demo.sv float_mul.sv --top-module fpu_demo
verilator --lint-only -Wall -DDEMO_FPU_ENABLE fpu_demo.sv float_mul.sv --top-module fpu_demo
```

See `07_fpu_removal_demo/commands.txt` for the synthesis steps.

## Notes

`docs/verilator_workflow_tr.txt` is my step-by-step workflow guide (in Turkish),
mapping each Vivado/Questa GUI step to its terminal equivalent.

The larger follow-up study on the real Vortex GPU lives in
[vortex-fpu-gating-dse](https://github.com/tolga5106c-cmyk/vortex-fpu-gating-dse).

## Tools

Verilator 5.x, Yosys, GTKWave — Ubuntu Linux.
