module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left20 : regular 20 0 t0 = true := by decide +kernel
theorem right20 : regular 0 20 t0 = true := by decide +kernel
theorem mixed20 : regular 20 (-3 / 20) t1 = true := by decide +kernel
theorem row20 : Block 20 21 :=
  one (i := 20) ⟨left20,right20,mixed20⟩
#print axioms row20
end Knot846.Strict
