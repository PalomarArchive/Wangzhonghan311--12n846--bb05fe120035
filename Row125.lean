module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left125 : regular 125 0 t0 = true := by decide +kernel
theorem right125 : regular 0 125 t0 = true := by decide +kernel
theorem mixed125 : regular 125 (-3 / 125) t1 = true := by decide +kernel
theorem row125 : Block 125 126 :=
  one (i := 125) ⟨left125,right125,mixed125⟩
#print axioms row125
end Knot846.Strict
