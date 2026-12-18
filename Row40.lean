module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left40 : regular 40 0 t0 = true := by decide +kernel
theorem right40 : regular 0 40 t0 = true := by decide +kernel
theorem mixed40 : regular 40 (-3 / 40) t1 = true := by decide +kernel
theorem row40 : Block 40 41 :=
  one (i := 40) ⟨left40,right40,mixed40⟩
#print axioms row40
end Knot846.Strict
