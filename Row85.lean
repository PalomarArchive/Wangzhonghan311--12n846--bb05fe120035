module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left85 : regular 85 0 t0 = true := by decide +kernel
theorem right85 : regular 0 85 t0 = true := by decide +kernel
theorem mixed85 : regular 85 (-3 / 85) t1 = true := by decide +kernel
theorem row85 : Block 85 86 :=
  one (i := 85) ⟨left85,right85,mixed85⟩
#print axioms row85
end Knot846.Strict
