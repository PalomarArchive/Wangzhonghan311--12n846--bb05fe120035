module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left104 : regular 104 0 t0 = true := by decide +kernel
theorem right104 : regular 0 104 t0 = true := by decide +kernel
theorem mixed104 : regular 104 (-3 / 104) t1 = true := by decide +kernel
theorem row104 : Block 104 105 :=
  one (i := 104) ⟨left104,right104,mixed104⟩
#print axioms row104
end Knot846.Strict
