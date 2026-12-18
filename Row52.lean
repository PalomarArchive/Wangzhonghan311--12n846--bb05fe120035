module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left52 : regular 52 0 t0 = true := by decide +kernel
theorem right52 : regular 0 52 t0 = true := by decide +kernel
theorem mixed52 : regular 52 (-3 / 52) t1 = true := by decide +kernel
theorem row52 : Block 52 53 :=
  one (i := 52) ⟨left52,right52,mixed52⟩
#print axioms row52
end Knot846.Strict
