module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left153 : regular 153 0 t0 = true := by decide +kernel
theorem right153 : regular 0 153 t0 = true := by decide +kernel
theorem mixed153 : regular 153 (-3 / 153) t1 = true := by decide +kernel
theorem row153 : Block 153 154 :=
  one (i := 153) ⟨left153,right153,mixed153⟩
#print axioms row153
end Knot846.Strict
