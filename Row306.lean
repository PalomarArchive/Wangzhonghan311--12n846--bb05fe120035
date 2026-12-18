module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left306 : regular 306 0 t0 = true := by decide +kernel
theorem right306 : regular 0 306 t0 = true := by decide +kernel
theorem mixed306 : regular 306 (-3 / 306) t1 = true := by decide +kernel
theorem row306 : Block 306 307 :=
  one (i := 306) ⟨left306,right306,mixed306⟩
#print axioms row306
end Knot846.Strict
