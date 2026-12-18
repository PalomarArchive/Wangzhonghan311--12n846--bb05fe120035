module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left98 : regular 98 0 t0 = true := by decide +kernel
theorem right98 : regular 0 98 t0 = true := by decide +kernel
theorem mixed98 : regular 98 (-3 / 98) t1 = true := by decide +kernel
theorem row98 : Block 98 99 :=
  one (i := 98) ⟨left98,right98,mixed98⟩
#print axioms row98
end Knot846.Strict
