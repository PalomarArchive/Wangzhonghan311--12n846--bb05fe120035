module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left116 : regular 116 0 t0 = true := by decide +kernel
theorem right116 : regular 0 116 t0 = true := by decide +kernel
theorem mixed116 : regular 116 (-3 / 116) t1 = true := by decide +kernel
theorem row116 : Block 116 117 :=
  one (i := 116) ⟨left116,right116,mixed116⟩
#print axioms row116
end Knot846.Strict
