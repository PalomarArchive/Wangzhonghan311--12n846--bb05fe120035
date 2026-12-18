module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left18 : regular 18 0 t0 = true := by decide +kernel
theorem right18 : regular 0 18 t0 = true := by decide +kernel
theorem mixed18 : regular 18 (-3 / 18) t1 = true := by decide +kernel
theorem row18 : Block 18 19 :=
  one (i := 18) ⟨left18,right18,mixed18⟩
#print axioms row18
end Knot846.Strict
