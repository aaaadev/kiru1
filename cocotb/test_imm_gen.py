import cocotb;
import random;

from cocotb.triggers import Timer
from enum import IntEnum

class ImmType(IntEnum):
    I = 0
    S = 1
    B = 2
    U = 3
    J = 4

MASK32 = 0xFFFFFFFF

def encode_imm(imm_type, imm):
    match imm_type:
        case ImmType.I:
            return (imm & 0xFFF) << 20
        
        case ImmType.S:
            return (
                ((imm >> 5) & 0x7F) << 25
                | (imm & 0x1F) << 7
            )
        
        case ImmType.B:
            return (
                ((imm >> 12) & 1) << 31
                | ((imm >> 5) & 0x3F) << 25
                | ((imm >> 1) & 0xF) << 8
                | ((imm >> 11) & 1) << 7
            )
            
        case ImmType.U:
            return imm & 0xFFFFF000
            
        case ImmType.J:
            return (
                ((imm >> 20) & 1) << 31
                | ((imm >> 1) & 0x3FF) << 21
                | ((imm >> 11) & 1) << 20
                | ((imm >> 12) & 0xFF) << 12
            )
            
async def check_imm(dut, imm_type, imm):
    instr = encode_imm(imm_type, imm)
    dut.instr_i.value = instr
    dut.imm_type_i.value = int(imm_type)
    await Timer(1, unit="ns")
    actual = int(dut.imm_o.value)
    expected = imm & MASK32
    assert actual == expected, (
        f"type={imm_type.name}, "
        f"instr=0x{instr:08x}, "
        f"expected=0x{expected:08x}, "
        f"actual=0x{actual:08x}"
    )
    
@cocotb.test()
async def test_random(dut):
    rng = random.Random(42)
    
    ranges = {
        ImmType.I: (-2048, 2048, 1),
        ImmType.S: (-2048, 2048, 1),
        ImmType.B: (-4096, 4096, 2),
        ImmType.U: (0, 1 << 32, 4096),
        ImmType.J: (-(1 << 20), 1 << 20, 2),
    }
    
    for imm_type, args in ranges.items():
        for _ in range(1000):
            imm = rng.randrange(*args)
            await check_imm(dut, imm_type, imm)
