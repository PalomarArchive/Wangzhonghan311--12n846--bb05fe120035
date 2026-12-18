module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left42 : regular 42 0 t0 = true := by decide +kernel
theorem right42 : regular 0 42 t0 = true := by decide +kernel
theorem mixed42 : regular 42 (-3 / 42) t1 = true := by decide +kernel
theorem row42 : Block 42 43 :=
  one (i := 42) ⟨left42,right42,mixed42⟩
#print axioms row42
end Knot846.Strict
