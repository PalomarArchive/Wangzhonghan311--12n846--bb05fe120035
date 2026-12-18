module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left240 : regular 240 0 t0 = true := by decide +kernel
theorem right240 : regular 0 240 t0 = true := by decide +kernel
theorem mixed240 : regular 240 (-3 / 240) t1 = true := by decide +kernel
theorem row240 : Block 240 241 :=
  one (i := 240) ⟨left240,right240,mixed240⟩
#print axioms row240
end Knot846.Strict
