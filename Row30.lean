module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left30 : regular 30 0 t0 = true := by decide +kernel
theorem right30 : regular 0 30 t0 = true := by decide +kernel
theorem mixed30 : regular 30 (-3 / 30) t1 = true := by decide +kernel
theorem row30 : Block 30 31 :=
  one (i := 30) ⟨left30,right30,mixed30⟩
#print axioms row30
end Knot846.Strict
