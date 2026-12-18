module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left120 : regular 120 0 t0 = true := by decide +kernel
theorem right120 : regular 0 120 t0 = true := by decide +kernel
theorem mixed120 : regular 120 (-3 / 120) t1 = true := by decide +kernel
theorem row120 : Block 120 121 :=
  one (i := 120) ⟨left120,right120,mixed120⟩
#print axioms row120
end Knot846.Strict
