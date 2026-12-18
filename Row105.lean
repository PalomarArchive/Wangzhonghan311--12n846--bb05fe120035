module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left105 : regular 105 0 t0 = true := by decide +kernel
theorem right105 : regular 0 105 t0 = true := by decide +kernel
theorem mixed105 : regular 105 (-3 / 105) t1 = true := by decide +kernel
theorem row105 : Block 105 106 :=
  one (i := 105) ⟨left105,right105,mixed105⟩
#print axioms row105
end Knot846.Strict
