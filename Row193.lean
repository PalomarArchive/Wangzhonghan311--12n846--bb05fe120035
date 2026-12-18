module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left193 : regular 193 0 t0 = true := by decide +kernel
theorem right193 : regular 0 193 t0 = true := by decide +kernel
theorem mixed193 : regular 193 (-3 / 193) t1 = true := by decide +kernel
theorem row193 : Block 193 194 :=
  one (i := 193) ⟨left193,right193,mixed193⟩
#print axioms row193
end Knot846.Strict
