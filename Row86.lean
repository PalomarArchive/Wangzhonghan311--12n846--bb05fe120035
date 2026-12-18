module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left86 : regular 86 0 t0 = true := by decide +kernel
theorem right86 : regular 0 86 t0 = true := by decide +kernel
theorem mixed86 : regular 86 (-3 / 86) t1 = true := by decide +kernel
theorem row86 : Block 86 87 :=
  one (i := 86) ⟨left86,right86,mixed86⟩
#print axioms row86
end Knot846.Strict
