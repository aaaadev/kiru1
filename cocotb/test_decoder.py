import cocotb
import random

from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge, ReadOnly, ClockCycles, Timer
from typing import Final

NUM_REGS: Final = 16
NUM_TESTS: Final = 1000

CTRL_FIELDS = [
    ("rs1_re", 1),
    ("rs2_re", 1),
    ("rd_we", 1),
    ("alu_op", 4),
    ("op_a_sel", 2),
    ("op_b_sel", 1),
    ("imm_type", 3),
    ("mem_req", 1),
    ("mem_we", 1),
    ("mem_unsigned", 1),
    ("mem_size", 2),
    ("branch_op", 3),
    ("jump_op", 2),
    ("wb_sel", 2),
    ("ecall", 1),
    ("ebreak", 1),
    ("illegal", 1),
]


def unpack_ctrl(value: int) -> dict[str, int]:
    result = {}

    for name, width in reversed(CTRL_FIELDS):
        result[name] = value & ((1 << width) - 1)
        value >>= width

    return result


async def check(dut, instr: int, **expected):
    dut.instr_i.value = instr

    await Timer(1, unit="ns")

    ctrl = unpack_ctrl(int(dut.ctrl_o.value))

    ctrl.update(
        {
            "rs1": int(dut.rs1_o.value),
            "rs2": int(dut.rs2_o.value),
            "rd": int(dut.rd_o.value),
        }
    )

    for name, value in expected.items():
        assert ctrl[name] == value, (
            f"instr=0x{instr:08X}, "
            f"signal={name}, "
            f"expected={value}, "
            f"actual={ctrl[name]}"
        )


async def initialize(dut):
    dut.instr_i.value = 0


@cocotb.test()
async def test_add(dut):
    # add x3, x1, x2
    await initialize(dut)
    await check(
        dut,
        0x002081B3,
        rs1=1,
        rs2=2,
        rd=3,
        rs1_re=0,
        rs2_re=0,
        rd_we=0,
        alu_op=0,
        op_a_sel=0,
        op_b_sel=0,
        mem_req=0,
        mem_we=0,
        wb_sel=0,
        illegal=0,
    )
