module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left28 : regular 28 0 t0 = true := by decide +kernel
theorem right28 : regular 0 28 t0 = true := by decide +kernel
theorem mixed28 : regular 28 (-3 / 28) t1 = true := by decide +kernel
theorem row28 : Block 28 29 :=
  one (i := 28) ⟨left28,right28,mixed28⟩
#print axioms row28
end Knot846.Strict
