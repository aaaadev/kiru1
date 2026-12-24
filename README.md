# KIRU1 (Efficient) RV32E IP

<img src="./core.png" width="30%" style="max-width: 100px; min-width: 50px;">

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
fusesoc run --target=sim kiru --UVM_TESTNAME=kiru1_smoke_test
```

## Cocotb
```
fusesoc run --target=tb_operand_unit kiru1:ip:kiru1:0.1.0
```
