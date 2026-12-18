module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left45 : regular 45 0 t0 = true := by decide +kernel
theorem right45 : regular 0 45 t0 = true := by decide +kernel
theorem mixed45 : regular 45 (-3 / 45) t1 = true := by decide +kernel
theorem row45 : Block 45 46 :=
  one (i := 45) ⟨left45,right45,mixed45⟩
#print axioms row45
end Knot846.Strict
