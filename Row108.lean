module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left108 : regular 108 0 t0 = true := by decide +kernel
theorem right108 : regular 0 108 t0 = true := by decide +kernel
theorem mixed108 : regular 108 (-3 / 108) t1 = true := by decide +kernel
theorem row108 : Block 108 109 :=
  one (i := 108) ⟨left108,right108,mixed108⟩
#print axioms row108
end Knot846.Strict
