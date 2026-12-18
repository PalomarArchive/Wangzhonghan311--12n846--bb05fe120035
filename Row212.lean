module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left212 : regular 212 0 t0 = true := by decide +kernel
theorem right212 : regular 0 212 t0 = true := by decide +kernel
theorem mixed212 : regular 212 (-3 / 212) t1 = true := by decide +kernel
theorem row212 : Block 212 213 :=
  one (i := 212) ⟨left212,right212,mixed212⟩
#print axioms row212
end Knot846.Strict
