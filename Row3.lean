module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left3 : regular 3 0 t0 = true := by decide +kernel
theorem right3 : regular 0 3 t0 = true := by decide +kernel
theorem mixed3 : regular 3 (-3 / 3) t1 = true := by decide +kernel
theorem row3 : Block 3 4 :=
  one (i := 3) ⟨left3,right3,mixed3⟩
#print axioms row3
end Knot846.Strict
