import cocotb
import random

from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge, ReadOnly, ClockCycles
from typing import Final

NUM_REGS: Final = 16
NUM_TESTS: Final = 1000

async def initialize(dut):
    dut.we_i.value = 0
    dut.waddr_i.value = 0
    dut.wdata_i.value = 0

    dut.raddr_a_i.value = 0
    dut.raddr_b_i.value = 0

    clock = Clock(dut.clk_i, 10, unit="ns")
    cocotb.start_soon(clock.start())

async def write_reg(dut, addr: int, data: int):
    await FallingEdge(dut.clk_i)

    dut.waddr_i.value = addr
    dut.wdata_i.value = data
    dut.we_i.value = 1

    await RisingEdge(dut.clk_i)
    await FallingEdge(dut.clk_i)

    dut.we_i.value = 0
    dut.waddr_i.value = 0
    dut.wdata_i.value = 0

async def read_regs(dut, addr_a: int, addr_b: int):
    dut.raddr_a_i.value = addr_a
    dut.raddr_b_i.value = addr_b

    await ReadOnly()

    return (
        int(dut.rdata_a_o.value),
        int(dut.rdata_b_o.value)
    )

async def read_reg(dut, addr: int):
    dut.raddr_a_i.value = addr

    await ReadOnly()

    return int(dut.rdata_a_o.value)

@cocotb.test()
async def test_zero_register_read(dut):
    await initialize(dut)
    
    a, b = await read_regs(dut, 0, 0)

    assert a == 0
    assert b == 0

@cocotb.test()
async def test_zero_register_write(dut):
    await initialize(dut)
    await write_reg(dut, 0, 0xDEADBEEF)
    a, b = await read_regs(dut, 0, 0)

    assert a == 0
    assert b == 0

@cocotb.test()
async def test_single_write(dut):
    await initialize(dut)
    for i in range(0, NUM_TESTS):
        addr = random.randint(1, NUM_REGS-1)
        data = random.getrandbits(32)
        await write_reg(dut, addr, data)
        readback = await read_reg(dut, addr)
        # dut._log.info(f"readback = 0x{readback:08X}")
        # dut._log.info(f"data = 0x{data:08X}")
        assert readback == data

@cocotb.test()
async def test_dual_read(dut):
    await initialize(dut)
    for i in range(0, NUM_TESTS):
        addr1 = random.randint(1, NUM_REGS-1)
        data1 = random.getrandbits(32)
        addr2 = random.randint(1, NUM_REGS-1)
        data2 = random.getrandbits(32)
        await write_reg(dut, addr1, data1)
        await write_reg(dut, addr2, data2)
        a, b = await read_regs(dut, addr1, addr2)
        assert a == data1
        assert b == data2