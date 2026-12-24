import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, Timer


@cocotb.test()
async def smoke(dut):
    cocotb.start_soon(Clock(dut.clk_i, 10, unit="ns").start())

    dut.rst_ni.value = 0
    dut.boot_addr_i.value = 0
    dut.imem_gnt_i.value = 0
    dut.imem_rvalid_i.value = 0
    dut.imem_rdata_i.value = 0
    dut.imem_err_i.value = 0
    dut.dmem_gnt_i.value = 0
    dut.dmem_rvalid_i.value = 0
    dut.dmem_rdata_i.value = 0
    dut.dmem_err_i.value = 0
    dut.trap_cause_i.value = 0

    await Timer(25, unit="ns")
    dut.rst_ni.value = 1
    await RisingEdge(dut.clk_i)
    await RisingEdge(dut.clk_i)

    dut._log.info("smoke test passed")
