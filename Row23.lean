module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left23 : regular 23 0 t0 = true := by decide +kernel
theorem right23 : regular 0 23 t0 = true := by decide +kernel
theorem mixed23 : regular 23 (-3 / 23) t1 = true := by decide +kernel
theorem row23 : Block 23 24 :=
  one (i := 23) ⟨left23,right23,mixed23⟩
#print axioms row23
end Knot846.Strict
