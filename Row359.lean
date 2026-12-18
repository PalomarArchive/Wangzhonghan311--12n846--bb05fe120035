module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left359 : regular 359 0 t0 = true := by decide +kernel
theorem right359 : regular 0 359 t0 = true := by decide +kernel
theorem mixed359 : regular 359 (-3 / 359) t1 = true := by decide +kernel
theorem row359 : Block 359 360 :=
  one (i := 359) ⟨left359,right359,mixed359⟩
#print axioms row359
end Knot846.Strict
