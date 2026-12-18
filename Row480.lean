module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left480 : regular 480 0 t0 = true := by decide +kernel
theorem right480 : regular 0 480 t0 = true := by decide +kernel
theorem mixed480 : regular 480 (-3 / 480) t1 = true := by decide +kernel
theorem row480 : Block 480 481 :=
  one (i := 480) ⟨left480,right480,mixed480⟩
#print axioms row480
end Knot846.Strict
