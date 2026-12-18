module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left4 : regular 4 0 t0 = true := by decide +kernel
theorem right4 : regular 0 4 t0 = true := by decide +kernel
theorem mixed4 : regular 4 (-3 / 4) t1 = true := by decide +kernel
theorem row4 : Block 4 5 :=
  one (i := 4) ⟨left4,right4,mixed4⟩
#print axioms row4
end Knot846.Strict
