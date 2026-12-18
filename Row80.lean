module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left80 : regular 80 0 t0 = true := by decide +kernel
theorem right80 : regular 0 80 t0 = true := by decide +kernel
theorem mixed80 : regular 80 (-3 / 80) t1 = true := by decide +kernel
theorem row80 : Block 80 81 :=
  one (i := 80) ⟨left80,right80,mixed80⟩
#print axioms row80
end Knot846.Strict
