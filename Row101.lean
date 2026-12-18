module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left101 : regular 101 0 t0 = true := by decide +kernel
theorem right101 : regular 0 101 t0 = true := by decide +kernel
theorem mixed101 : regular 101 (-3 / 101) t1 = true := by decide +kernel
theorem row101 : Block 101 102 :=
  one (i := 101) ⟨left101,right101,mixed101⟩
#print axioms row101
end Knot846.Strict
