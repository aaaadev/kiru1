import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge, ReadOnly


async def initialize(dut):
    dut.rst_ni.value = 0
    dut.valid_i.value = 0
    dut.rs1_i.value = 0
    dut.rs2_i.value = 0
    dut.use_rs1_i.value = 0
    dut.use_rs2_i.value = 0
    dut.wb_en_i.value = 0
    dut.wb_addr_i.value = 0
    dut.wb_data_i.value = 0

    cocotb.start_soon(Clock(dut.clk_i, 10, unit="ns").start())

    for _ in range(3):
        await RisingEdge(dut.clk_i)

    await FallingEdge(dut.clk_i)
    dut.rst_ni.value = 1
    await RisingEdge(dut.clk_i)

@cocotb.test()
async def test_reset(dut):
    await initialize(dut)

    await ReadOnly()

    assert dut.stall_o.value == 0
    assert dut.rs1_data_o.value == 0
    assert dut.rs2_data_o.value == 0