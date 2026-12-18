module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left13 : regular 13 0 t0 = true := by decide +kernel
theorem right13 : regular 0 13 t0 = true := by decide +kernel
theorem mixed13 : regular 13 (-3 / 13) t1 = true := by decide +kernel
theorem row13 : Block 13 14 :=
  one (i := 13) ⟨left13,right13,mixed13⟩
#print axioms row13
end Knot846.Strict
