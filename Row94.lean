module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left94 : regular 94 0 t0 = true := by decide +kernel
theorem right94 : regular 0 94 t0 = true := by decide +kernel
theorem mixed94 : regular 94 (-3 / 94) t1 = true := by decide +kernel
theorem row94 : Block 94 95 :=
  one (i := 94) ⟨left94,right94,mixed94⟩
#print axioms row94
end Knot846.Strict
