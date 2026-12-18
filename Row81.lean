module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left81 : regular 81 0 t0 = true := by decide +kernel
theorem right81 : regular 0 81 t0 = true := by decide +kernel
theorem mixed81 : regular 81 (-3 / 81) t1 = true := by decide +kernel
theorem row81 : Block 81 82 :=
  one (i := 81) ⟨left81,right81,mixed81⟩
#print axioms row81
end Knot846.Strict
