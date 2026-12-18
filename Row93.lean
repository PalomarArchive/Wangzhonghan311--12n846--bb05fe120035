module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left93 : regular 93 0 t0 = true := by decide +kernel
theorem right93 : regular 0 93 t0 = true := by decide +kernel
theorem mixed93 : regular 93 (-3 / 93) t1 = true := by decide +kernel
theorem row93 : Block 93 94 :=
  one (i := 93) ⟨left93,right93,mixed93⟩
#print axioms row93
end Knot846.Strict
