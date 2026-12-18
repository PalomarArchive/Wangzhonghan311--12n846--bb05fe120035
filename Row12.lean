module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left12 : regular 12 0 t0 = true := by decide +kernel
theorem right12 : regular 0 12 t0 = true := by decide +kernel
theorem mixed12 : regular 12 (-3 / 12) t1 = true := by decide +kernel
theorem row12 : Block 12 13 :=
  one (i := 12) ⟨left12,right12,mixed12⟩
#print axioms row12
end Knot846.Strict
