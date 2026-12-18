module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left90 : regular 90 0 t0 = true := by decide +kernel
theorem right90 : regular 0 90 t0 = true := by decide +kernel
theorem mixed90 : regular 90 (-3 / 90) t1 = true := by decide +kernel
theorem row90 : Block 90 91 :=
  one (i := 90) ⟨left90,right90,mixed90⟩
#print axioms row90
end Knot846.Strict
