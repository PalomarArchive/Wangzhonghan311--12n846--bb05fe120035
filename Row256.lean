module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left256 : regular 256 0 t0 = true := by decide +kernel
theorem right256 : regular 0 256 t0 = true := by decide +kernel
theorem mixed256 : regular 256 (-3 / 256) t1 = true := by decide +kernel
theorem row256 : Block 256 257 :=
  one (i := 256) ⟨left256,right256,mixed256⟩
#print axioms row256
end Knot846.Strict
