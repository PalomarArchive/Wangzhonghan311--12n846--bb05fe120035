module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left140 : regular 140 0 t0 = true := by decide +kernel
theorem right140 : regular 0 140 t0 = true := by decide +kernel
theorem mixed140 : regular 140 (-3 / 140) t1 = true := by decide +kernel
theorem row140 : Block 140 141 :=
  one (i := 140) ⟨left140,right140,mixed140⟩
#print axioms row140
end Knot846.Strict
