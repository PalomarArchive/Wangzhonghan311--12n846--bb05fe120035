module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left92 : regular 92 0 t0 = true := by decide +kernel
theorem right92 : regular 0 92 t0 = true := by decide +kernel
theorem mixed92 : regular 92 (-3 / 92) t1 = true := by decide +kernel
theorem row92 : Block 92 93 :=
  one (i := 92) ⟨left92,right92,mixed92⟩
#print axioms row92
end Knot846.Strict
