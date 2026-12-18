module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left47 : regular 47 0 t0 = true := by decide +kernel
theorem right47 : regular 0 47 t0 = true := by decide +kernel
theorem mixed47 : regular 47 (-3 / 47) t1 = true := by decide +kernel
theorem row47 : Block 47 48 :=
  one (i := 47) ⟨left47,right47,mixed47⟩
#print axioms row47
end Knot846.Strict
