module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left106 : regular 106 0 t0 = true := by decide +kernel
theorem right106 : regular 0 106 t0 = true := by decide +kernel
theorem mixed106 : regular 106 (-3 / 106) t1 = true := by decide +kernel
theorem row106 : Block 106 107 :=
  one (i := 106) ⟨left106,right106,mixed106⟩
#print axioms row106
end Knot846.Strict
