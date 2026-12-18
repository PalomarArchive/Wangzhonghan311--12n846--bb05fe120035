module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left152 : regular 152 0 t0 = true := by decide +kernel
theorem right152 : regular 0 152 t0 = true := by decide +kernel
theorem mixed152 : regular 152 (-3 / 152) t1 = true := by decide +kernel
theorem row152 : Block 152 153 :=
  one (i := 152) ⟨left152,right152,mixed152⟩
#print axioms row152
end Knot846.Strict
