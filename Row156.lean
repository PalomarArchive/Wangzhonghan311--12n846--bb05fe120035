module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left156 : regular 156 0 t0 = true := by decide +kernel
theorem right156 : regular 0 156 t0 = true := by decide +kernel
theorem mixed156 : regular 156 (-3 / 156) t1 = true := by decide +kernel
theorem row156 : Block 156 157 :=
  one (i := 156) ⟨left156,right156,mixed156⟩
#print axioms row156
end Knot846.Strict
