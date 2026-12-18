module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left43 : regular 43 0 t0 = true := by decide +kernel
theorem right43 : regular 0 43 t0 = true := by decide +kernel
theorem mixed43 : regular 43 (-3 / 43) t1 = true := by decide +kernel
theorem row43 : Block 43 44 :=
  one (i := 43) ⟨left43,right43,mixed43⟩
#print axioms row43
end Knot846.Strict
