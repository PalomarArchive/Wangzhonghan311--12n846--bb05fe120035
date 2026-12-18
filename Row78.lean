module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left78 : regular 78 0 t0 = true := by decide +kernel
theorem right78 : regular 0 78 t0 = true := by decide +kernel
theorem mixed78 : regular 78 (-3 / 78) t1 = true := by decide +kernel
theorem row78 : Block 78 79 :=
  one (i := 78) ⟨left78,right78,mixed78⟩
#print axioms row78
end Knot846.Strict
