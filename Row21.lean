module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left21 : regular 21 0 t0 = true := by decide +kernel
theorem right21 : regular 0 21 t0 = true := by decide +kernel
theorem mixed21 : regular 21 (-3 / 21) t1 = true := by decide +kernel
theorem row21 : Block 21 22 :=
  one (i := 21) ⟨left21,right21,mixed21⟩
#print axioms row21
end Knot846.Strict
