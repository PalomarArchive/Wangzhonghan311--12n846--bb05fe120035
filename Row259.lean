module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left259 : regular 259 0 t0 = true := by decide +kernel
theorem right259 : regular 0 259 t0 = true := by decide +kernel
theorem mixed259 : regular 259 (-3 / 259) t1 = true := by decide +kernel
theorem row259 : Block 259 260 :=
  one (i := 259) ⟨left259,right259,mixed259⟩
#print axioms row259
end Knot846.Strict
