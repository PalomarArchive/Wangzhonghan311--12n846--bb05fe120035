module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left141 : regular 141 0 t0 = true := by decide +kernel
theorem right141 : regular 0 141 t0 = true := by decide +kernel
theorem mixed141 : regular 141 (-3 / 141) t1 = true := by decide +kernel
theorem row141 : Block 141 142 :=
  one (i := 141) ⟨left141,right141,mixed141⟩
#print axioms row141
end Knot846.Strict
