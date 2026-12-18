module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left41 : regular 41 0 t0 = true := by decide +kernel
theorem right41 : regular 0 41 t0 = true := by decide +kernel
theorem mixed41 : regular 41 (-3 / 41) t1 = true := by decide +kernel
theorem row41 : Block 41 42 :=
  one (i := 41) ⟨left41,right41,mixed41⟩
#print axioms row41
end Knot846.Strict
