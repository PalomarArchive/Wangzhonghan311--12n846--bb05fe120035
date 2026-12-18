module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left46 : regular 46 0 t0 = true := by decide +kernel
theorem right46 : regular 0 46 t0 = true := by decide +kernel
theorem mixed46 : regular 46 (-3 / 46) t1 = true := by decide +kernel
theorem row46 : Block 46 47 :=
  one (i := 46) ⟨left46,right46,mixed46⟩
#print axioms row46
end Knot846.Strict
