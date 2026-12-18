module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left216 : regular 216 0 t0 = true := by decide +kernel
theorem right216 : regular 0 216 t0 = true := by decide +kernel
theorem mixed216 : regular 216 (-3 / 216) t1 = true := by decide +kernel
theorem row216 : Block 216 217 :=
  one (i := 216) ⟨left216,right216,mixed216⟩
#print axioms row216
end Knot846.Strict
