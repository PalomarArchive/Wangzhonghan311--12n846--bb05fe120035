module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left70 : regular 70 0 t0 = true := by decide +kernel
theorem right70 : regular 0 70 t0 = true := by decide +kernel
theorem mixed70 : regular 70 (-3 / 70) t1 = true := by decide +kernel
theorem row70 : Block 70 71 :=
  one (i := 70) ⟨left70,right70,mixed70⟩
#print axioms row70
end Knot846.Strict
