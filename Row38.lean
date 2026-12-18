module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left38 : regular 38 0 t0 = true := by decide +kernel
theorem right38 : regular 0 38 t0 = true := by decide +kernel
theorem mixed38 : regular 38 (-3 / 38) t1 = true := by decide +kernel
theorem row38 : Block 38 39 :=
  one (i := 38) ⟨left38,right38,mixed38⟩
#print axioms row38
end Knot846.Strict
