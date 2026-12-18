module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left146 : regular 146 0 t0 = true := by decide +kernel
theorem right146 : regular 0 146 t0 = true := by decide +kernel
theorem mixed146 : regular 146 (-3 / 146) t1 = true := by decide +kernel
theorem row146 : Block 146 147 :=
  one (i := 146) ⟨left146,right146,mixed146⟩
#print axioms row146
end Knot846.Strict
