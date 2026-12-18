module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left54 : regular 54 0 t0 = true := by decide +kernel
theorem right54 : regular 0 54 t0 = true := by decide +kernel
theorem mixed54 : regular 54 (-3 / 54) t1 = true := by decide +kernel
theorem row54 : Block 54 55 :=
  one (i := 54) ⟨left54,right54,mixed54⟩
#print axioms row54
end Knot846.Strict
