module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left219 : regular 219 0 t0 = true := by decide +kernel
theorem right219 : regular 0 219 t0 = true := by decide +kernel
theorem mixed219 : regular 219 (-3 / 219) t1 = true := by decide +kernel
theorem row219 : Block 219 220 :=
  one (i := 219) ⟨left219,right219,mixed219⟩
#print axioms row219
end Knot846.Strict
