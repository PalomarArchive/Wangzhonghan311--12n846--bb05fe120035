module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left10 : regular 10 0 t0 = true := by decide +kernel
theorem right10 : regular 0 10 t0 = true := by decide +kernel
theorem mixed10 : regular 10 (-3 / 10) t1 = true := by decide +kernel
theorem row10 : Block 10 11 :=
  one (i := 10) ⟨left10,right10,mixed10⟩
#print axioms row10
end Knot846.Strict
