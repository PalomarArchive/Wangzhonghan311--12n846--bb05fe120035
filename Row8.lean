module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left8 : regular 8 0 t0 = true := by decide +kernel
theorem right8 : regular 0 8 t0 = true := by decide +kernel
theorem mixed8 : regular 8 (-3 / 8) t1 = true := by decide +kernel
theorem row8 : Block 8 9 :=
  one (i := 8) ⟨left8,right8,mixed8⟩
#print axioms row8
end Knot846.Strict
