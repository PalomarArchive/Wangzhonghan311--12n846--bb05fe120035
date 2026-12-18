module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left138 : regular 138 0 t0 = true := by decide +kernel
theorem right138 : regular 0 138 t0 = true := by decide +kernel
theorem mixed138 : regular 138 (-3 / 138) t1 = true := by decide +kernel
theorem row138 : Block 138 139 :=
  one (i := 138) ⟨left138,right138,mixed138⟩
#print axioms row138
end Knot846.Strict
