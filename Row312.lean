module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left312 : regular 312 0 t0 = true := by decide +kernel
theorem right312 : regular 0 312 t0 = true := by decide +kernel
theorem mixed312 : regular 312 (-3 / 312) t1 = true := by decide +kernel
theorem row312 : Block 312 313 :=
  one (i := 312) ⟨left312,right312,mixed312⟩
#print axioms row312
end Knot846.Strict
