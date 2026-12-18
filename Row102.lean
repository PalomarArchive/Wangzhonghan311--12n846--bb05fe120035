module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left102 : regular 102 0 t0 = true := by decide +kernel
theorem right102 : regular 0 102 t0 = true := by decide +kernel
theorem mixed102 : regular 102 (-3 / 102) t1 = true := by decide +kernel
theorem row102 : Block 102 103 :=
  one (i := 102) ⟨left102,right102,mixed102⟩
#print axioms row102
end Knot846.Strict
