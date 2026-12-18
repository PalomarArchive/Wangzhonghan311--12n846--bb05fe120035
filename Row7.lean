module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left7 : regular 7 0 t0 = true := by decide +kernel
theorem right7 : regular 0 7 t0 = true := by decide +kernel
theorem mixed7 : regular 7 (-3 / 7) t1 = true := by decide +kernel
theorem row7 : Block 7 8 :=
  one (i := 7) ⟨left7,right7,mixed7⟩
#print axioms row7
end Knot846.Strict
