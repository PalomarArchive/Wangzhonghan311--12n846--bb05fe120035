module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left26 : regular 26 0 t0 = true := by decide +kernel
theorem right26 : regular 0 26 t0 = true := by decide +kernel
theorem mixed26 : regular 26 (-3 / 26) t1 = true := by decide +kernel
theorem row26 : Block 26 27 :=
  one (i := 26) ⟨left26,right26,mixed26⟩
#print axioms row26
end Knot846.Strict
