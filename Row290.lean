module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left290 : regular 290 0 t0 = true := by decide +kernel
theorem right290 : regular 0 290 t0 = true := by decide +kernel
theorem mixed290 : regular 290 (-3 / 290) t1 = true := by decide +kernel
theorem row290 : Block 290 291 :=
  one (i := 290) ⟨left290,right290,mixed290⟩
#print axioms row290
end Knot846.Strict
