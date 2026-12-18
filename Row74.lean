module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left74 : regular 74 0 t0 = true := by decide +kernel
theorem right74 : regular 0 74 t0 = true := by decide +kernel
theorem mixed74 : regular 74 (-3 / 74) t1 = true := by decide +kernel
theorem row74 : Block 74 75 :=
  one (i := 74) ⟨left74,right74,mixed74⟩
#print axioms row74
end Knot846.Strict
