import cocotb
import random

from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge, ReadOnly, ClockCycles
from typing import Final

NUM_TESTS: Final = 1000
ADDR_WIDTH: Final = 9
DATA_WIDTH: Final = 32

async def initialize(dut):
    dut.en_i.value = 0
    dut.we_i.value = 0
    dut.be_i.value = 0
    dut.addr_i.value = 0
    dut.wdata_i.value = 0

    clock = Clock(dut.clk_i, 10, unit="ns")
    cocotb.start_soon(clock.start())

async def write_mem(dut, addr: int, data: int):
    dut.be_i.value = 15
    dut.en_i.value = 1
    dut.we_i.value = 1
    dut.addr_i.value = addr
    dut.wdata_i.value = data
    await ClockCycles(dut.clk_i, 1)
    dut.en_i.value = 0
    dut.we_i.value = 0
    dut.be_i.value = 0
    dut.addr_i.value = 0
    dut.wdata_i.value = 0

async def read_mem(dut, addr: int):
    dut.en_i.value = 1
    dut.addr_i.value = addr
    await RisingEdge(dut.clk_i)
    await ReadOnly()
    data = int(dut.rdata_o.value)
    await FallingEdge(dut.clk_i)
    dut.en_i.value = 0
    dut.addr_i.value = 0
    return data

@cocotb.test()
async def test_readback(dut):
    await initialize(dut)
    for i in range(0, NUM_TESTS):
        addr = random.getrandbits(ADDR_WIDTH)
        data = random.getrandbits(DATA_WIDTH)
        await write_mem(dut, addr, data)
        a = await read_mem(dut, addr)
        # dut._log.info(f"a = 0x{a:08X}")
        # dut._log.info(f"data = 0x{data:08X}")
        assert a == data
        