module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left303 : regular 303 0 t0 = true := by decide +kernel
theorem right303 : regular 0 303 t0 = true := by decide +kernel
theorem mixed303 : regular 303 (-3 / 303) t1 = true := by decide +kernel
theorem row303 : Block 303 304 :=
  one (i := 303) ⟨left303,right303,mixed303⟩
#print axioms row303
end Knot846.Strict
