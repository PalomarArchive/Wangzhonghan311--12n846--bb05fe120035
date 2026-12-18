module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left75 : regular 75 0 t0 = true := by decide +kernel
theorem right75 : regular 0 75 t0 = true := by decide +kernel
theorem mixed75 : regular 75 (-3 / 75) t1 = true := by decide +kernel
theorem row75 : Block 75 76 :=
  one (i := 75) ⟨left75,right75,mixed75⟩
#print axioms row75
end Knot846.Strict
