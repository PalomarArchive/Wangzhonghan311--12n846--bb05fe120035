module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left5 : regular 5 0 t0 = true := by decide +kernel
theorem right5 : regular 0 5 t0 = true := by decide +kernel
theorem mixed5 : regular 5 (-3 / 5) t1 = true := by decide +kernel
theorem row5 : Block 5 6 :=
  one (i := 5) ⟨left5,right5,mixed5⟩
#print axioms row5
end Knot846.Strict
