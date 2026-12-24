namespace Kiru1

structure ArchState where
  pc   : BitVec 32
  regs : List (BitVec 32)
  deriving DecidableEq, Repr

end Kiru1
