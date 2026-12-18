module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left14 : regular 14 0 t0 = true := by decide +kernel
theorem right14 : regular 0 14 t0 = true := by decide +kernel
theorem mixed14 : regular 14 (-3 / 14) t1 = true := by decide +kernel
theorem row14 : Block 14 15 :=
  one (i := 14) ⟨left14,right14,mixed14⟩
#print axioms row14
end Knot846.Strict
