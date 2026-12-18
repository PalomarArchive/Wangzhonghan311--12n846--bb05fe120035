module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left161 : regular 161 0 t0 = true := by decide +kernel
theorem right161 : regular 0 161 t0 = true := by decide +kernel
theorem mixed161 : regular 161 (-3 / 161) t1 = true := by decide +kernel
theorem row161 : Block 161 162 :=
  one (i := 161) ⟨left161,right161,mixed161⟩
#print axioms row161
end Knot846.Strict
