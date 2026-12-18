module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left113 : regular 113 0 t0 = true := by decide +kernel
theorem right113 : regular 0 113 t0 = true := by decide +kernel
theorem mixed113 : regular 113 (-3 / 113) t1 = true := by decide +kernel
theorem row113 : Block 113 114 :=
  one (i := 113) ⟨left113,right113,mixed113⟩
#print axioms row113
end Knot846.Strict
