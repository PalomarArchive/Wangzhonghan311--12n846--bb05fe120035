module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left235 : regular 235 0 t0 = true := by decide +kernel
theorem right235 : regular 0 235 t0 = true := by decide +kernel
theorem mixed235 : regular 235 (-3 / 235) t1 = true := by decide +kernel
theorem row235 : Block 235 236 :=
  one (i := 235) ⟨left235,right235,mixed235⟩
#print axioms row235
end Knot846.Strict
