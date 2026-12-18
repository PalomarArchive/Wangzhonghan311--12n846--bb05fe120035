module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left423 : regular 423 0 t0 = true := by decide +kernel
theorem right423 : regular 0 423 t0 = true := by decide +kernel
theorem mixed423 : regular 423 (-3 / 423) t1 = true := by decide +kernel
theorem row423 : Block 423 424 :=
  one (i := 423) ⟨left423,right423,mixed423⟩
#print axioms row423
end Knot846.Strict
