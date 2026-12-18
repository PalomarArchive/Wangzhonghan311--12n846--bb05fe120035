module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left126 : regular 126 0 t0 = true := by decide +kernel
theorem right126 : regular 0 126 t0 = true := by decide +kernel
theorem mixed126 : regular 126 (-3 / 126) t1 = true := by decide +kernel
theorem row126 : Block 126 127 :=
  one (i := 126) ⟨left126,right126,mixed126⟩
#print axioms row126
end Knot846.Strict
