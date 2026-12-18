module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left69 : regular 69 0 t0 = true := by decide +kernel
theorem right69 : regular 0 69 t0 = true := by decide +kernel
theorem mixed69 : regular 69 (-3 / 69) t1 = true := by decide +kernel
theorem row69 : Block 69 70 :=
  one (i := 69) ⟨left69,right69,mixed69⟩
#print axioms row69
end Knot846.Strict
