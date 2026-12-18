module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left370 : regular 370 0 t0 = true := by decide +kernel
theorem right370 : regular 0 370 t0 = true := by decide +kernel
theorem mixed370 : regular 370 (-3 / 370) t1 = true := by decide +kernel
theorem row370 : Block 370 371 :=
  one (i := 370) ⟨left370,right370,mixed370⟩
#print axioms row370
end Knot846.Strict
