module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left19 : regular 19 0 t0 = true := by decide +kernel
theorem right19 : regular 0 19 t0 = true := by decide +kernel
theorem mixed19 : regular 19 (-3 / 19) t1 = true := by decide +kernel
theorem row19 : Block 19 20 :=
  one (i := 19) ⟨left19,right19,mixed19⟩
#print axioms row19
end Knot846.Strict
