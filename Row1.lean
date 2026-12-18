module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left1 : regular 1 0 t0 = true := by decide +kernel
theorem right1 : regular 0 1 t0 = true := by decide +kernel
theorem mixed1 : regular 1 (-3 / 1) t1 = true := by decide +kernel
theorem row1 : Block 1 2 :=
  one (i := 1) ⟨left1,right1,mixed1⟩
#print axioms row1
end Knot846.Strict
