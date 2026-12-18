module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left9 : regular 9 0 t0 = true := by decide +kernel
theorem right9 : regular 0 9 t0 = true := by decide +kernel
theorem mixed9 : regular 9 (-3 / 9) t1 = true := by decide +kernel
theorem row9 : Block 9 10 :=
  one (i := 9) ⟨left9,right9,mixed9⟩
#print axioms row9
end Knot846.Strict
