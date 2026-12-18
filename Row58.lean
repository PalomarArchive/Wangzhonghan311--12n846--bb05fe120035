module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left58 : regular 58 0 t0 = true := by decide +kernel
theorem right58 : regular 0 58 t0 = true := by decide +kernel
theorem mixed58 : regular 58 (-3 / 58) t1 = true := by decide +kernel
theorem row58 : Block 58 59 :=
  one (i := 58) ⟨left58,right58,mixed58⟩
#print axioms row58
end Knot846.Strict
