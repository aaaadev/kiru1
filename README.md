# KIRU1 (Efficient) RV32E IP

<img src="./core.png" width="30%" style="max-width: 100px; min-width: 50px;">

![KIRU1](./kiru1.png)

A minimal, customizable RV32E core with high efficiency.

Supports Xilinx, Altera FPGAs and IHP130 PDK.

This IP is currently in work-in-progress.

## Getting Started

```bash
git submodule update --init --recursive
```

## Lint
```bash
fusesoc run --target=lint kiru1
```

## UVM
```bash
fusesoc run --target=sim kiru1 --UVM_TESTNAME=kiru1_smoke_test
```

## Cocotb
```bash
fusesoc run --target=tb_regfile kiru1
```
### SRAM - Altera
```bash
fusesoc run --target=tb_sram_altera kiru1
```
### SRAM - Xilinx
```bash
fusesoc run --target=tb_sram_xilinx kiru1
```
### SRAM - IHP130
```bash
fusesoc run --target=tb_sram_ihp130 kiru1
```

### Decoder
```bash
fusesoc run --target=tb_decoder kiru1
```

### ImmGen
```bash
fusesoc run --target=tb_imm_gen kiru1
```

### OpMux
```bash
fusesoc run --target=tb_op_mux kiru1
```