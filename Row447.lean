module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left447 : regular 447 0 t0 = true := by decide +kernel
theorem right447 : regular 0 447 t0 = true := by decide +kernel
theorem mixed447 : regular 447 (-3 / 447) t1 = true := by decide +kernel
theorem row447 : Block 447 448 :=
  one (i := 447) ⟨left447,right447,mixed447⟩
#print axioms row447
end Knot846.Strict
