module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left2 : regular 2 0 t0 = true := by decide +kernel
theorem right2 : regular 0 2 t0 = true := by decide +kernel
theorem mixed2 : regular 2 (-3 / 2) t1 = true := by decide +kernel
theorem row2 : Block 2 3 :=
  one (i := 2) ⟨left2,right2,mixed2⟩
#print axioms row2
end Knot846.Strict
