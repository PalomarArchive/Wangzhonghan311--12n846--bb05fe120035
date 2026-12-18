module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left61 : regular 61 0 t0 = true := by decide +kernel
theorem right61 : regular 0 61 t0 = true := by decide +kernel
theorem mixed61 : regular 61 (-3 / 61) t1 = true := by decide +kernel
theorem row61 : Block 61 62 :=
  one (i := 61) ⟨left61,right61,mixed61⟩
#print axioms row61
end Knot846.Strict
