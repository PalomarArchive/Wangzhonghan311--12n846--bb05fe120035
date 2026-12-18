module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left91 : regular 91 0 t0 = true := by decide +kernel
theorem right91 : regular 0 91 t0 = true := by decide +kernel
theorem mixed91 : regular 91 (-3 / 91) t1 = true := by decide +kernel
theorem row91 : Block 91 92 :=
  one (i := 91) ⟨left91,right91,mixed91⟩
#print axioms row91
end Knot846.Strict
