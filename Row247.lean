module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left247 : regular 247 0 t0 = true := by decide +kernel
theorem right247 : regular 0 247 t0 = true := by decide +kernel
theorem mixed247 : regular 247 (-3 / 247) t1 = true := by decide +kernel
theorem row247 : Block 247 248 :=
  one (i := 247) ⟨left247,right247,mixed247⟩
#print axioms row247
end Knot846.Strict
