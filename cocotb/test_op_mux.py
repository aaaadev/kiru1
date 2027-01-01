import cocotb
import random

from cocotb.triggers import Timer

NUM_TESTS = 1000

@cocotb.test()
async def test_op_mux(dut):
    rng = random.Random(42)

    for _ in range(NUM_TESTS):
        rs1 = rng.getrandbits(32)
        rs2 = rng.getrandbits(32)
        pc = rng.getrandbits(32)
        imm = rng.getrandbits(32)

        dut.rs1_data_i.value = rs1
        dut.rs2_data_i.value = rs2
        dut.pc_i.value = pc
        dut.imm_i.value = imm

        expected_a = [rs1, pc, 0, 0]
        expected_b = [rs2, imm, 4, 0]

        for a_sel in range(4):
            for b_sel in range(4):
                dut.op_a_sel_i.value = a_sel
                dut.op_b_sel_i.value = b_sel

                await Timer(1, unit="ns")

                assert int(dut.op_a_o.value == expected_a[a_sel])
                assert int(dut.op_b_o.value == expected_b[b_sel])
