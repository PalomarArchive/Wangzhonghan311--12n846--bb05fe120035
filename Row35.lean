module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left35 : regular 35 0 t0 = true := by decide +kernel
theorem right35 : regular 0 35 t0 = true := by decide +kernel
theorem mixed35 : regular 35 (-3 / 35) t1 = true := by decide +kernel
theorem row35 : Block 35 36 :=
  one (i := 35) ⟨left35,right35,mixed35⟩
#print axioms row35
end Knot846.Strict
