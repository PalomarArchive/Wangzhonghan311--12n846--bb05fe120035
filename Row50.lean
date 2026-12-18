module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left50 : regular 50 0 t0 = true := by decide +kernel
theorem right50 : regular 0 50 t0 = true := by decide +kernel
theorem mixed50 : regular 50 (-3 / 50) t1 = true := by decide +kernel
theorem row50 : Block 50 51 :=
  one (i := 50) ⟨left50,right50,mixed50⟩
#print axioms row50
end Knot846.Strict
