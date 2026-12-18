module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left63 : regular 63 0 t0 = true := by decide +kernel
theorem right63 : regular 0 63 t0 = true := by decide +kernel
theorem mixed63 : regular 63 (-3 / 63) t1 = true := by decide +kernel
theorem row63 : Block 63 64 :=
  one (i := 63) ⟨left63,right63,mixed63⟩
#print axioms row63
end Knot846.Strict
