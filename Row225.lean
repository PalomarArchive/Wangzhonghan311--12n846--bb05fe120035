module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left225 : regular 225 0 t0 = true := by decide +kernel
theorem right225 : regular 0 225 t0 = true := by decide +kernel
theorem mixed225 : regular 225 (-3 / 225) t1 = true := by decide +kernel
theorem row225 : Block 225 226 :=
  one (i := 225) ⟨left225,right225,mixed225⟩
#print axioms row225
end Knot846.Strict
