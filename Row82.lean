module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left82 : regular 82 0 t0 = true := by decide +kernel
theorem right82 : regular 0 82 t0 = true := by decide +kernel
theorem mixed82 : regular 82 (-3 / 82) t1 = true := by decide +kernel
theorem row82 : Block 82 83 :=
  one (i := 82) ⟨left82,right82,mixed82⟩
#print axioms row82
end Knot846.Strict
