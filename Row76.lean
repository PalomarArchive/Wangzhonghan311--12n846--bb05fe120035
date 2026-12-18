module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left76 : regular 76 0 t0 = true := by decide +kernel
theorem right76 : regular 0 76 t0 = true := by decide +kernel
theorem mixed76 : regular 76 (-3 / 76) t1 = true := by decide +kernel
theorem row76 : Block 76 77 :=
  one (i := 76) ⟨left76,right76,mixed76⟩
#print axioms row76
end Knot846.Strict
