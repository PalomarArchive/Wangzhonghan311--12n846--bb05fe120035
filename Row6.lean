module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left6 : regular 6 0 t0 = true := by decide +kernel
theorem right6 : regular 0 6 t0 = true := by decide +kernel
theorem mixed6 : regular 6 (-3 / 6) t1 = true := by decide +kernel
theorem row6 : Block 6 7 :=
  one (i := 6) ⟨left6,right6,mixed6⟩
#print axioms row6
end Knot846.Strict
