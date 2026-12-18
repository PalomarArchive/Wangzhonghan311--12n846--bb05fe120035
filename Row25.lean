module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left25 : regular 25 0 t0 = true := by decide +kernel
theorem right25 : regular 0 25 t0 = true := by decide +kernel
theorem mixed25 : regular 25 (-3 / 25) t1 = true := by decide +kernel
theorem row25 : Block 25 26 :=
  one (i := 25) ⟨left25,right25,mixed25⟩
#print axioms row25
end Knot846.Strict
