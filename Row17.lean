module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left17 : regular 17 0 t0 = true := by decide +kernel
theorem right17 : regular 0 17 t0 = true := by decide +kernel
theorem mixed17 : regular 17 (-3 / 17) t1 = true := by decide +kernel
theorem row17 : Block 17 18 :=
  one (i := 17) ⟨left17,right17,mixed17⟩
#print axioms row17
end Knot846.Strict
