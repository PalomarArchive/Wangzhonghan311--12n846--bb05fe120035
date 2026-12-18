module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left37 : regular 37 0 t0 = true := by decide +kernel
theorem right37 : regular 0 37 t0 = true := by decide +kernel
theorem mixed37 : regular 37 (-3 / 37) t1 = true := by decide +kernel
theorem row37 : Block 37 38 :=
  one (i := 37) ⟨left37,right37,mixed37⟩
#print axioms row37
end Knot846.Strict
