module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left128 : regular 128 0 t0 = true := by decide +kernel
theorem right128 : regular 0 128 t0 = true := by decide +kernel
theorem mixed128 : regular 128 (-3 / 128) t1 = true := by decide +kernel
theorem row128 : Block 128 129 :=
  one (i := 128) ⟨left128,right128,mixed128⟩
#print axioms row128
end Knot846.Strict
