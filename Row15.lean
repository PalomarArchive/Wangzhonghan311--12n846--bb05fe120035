module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left15 : regular 15 0 t0 = true := by decide +kernel
theorem right15 : regular 0 15 t0 = true := by decide +kernel
theorem mixed15 : regular 15 (-3 / 15) t1 = true := by decide +kernel
theorem row15 : Block 15 16 :=
  one (i := 15) ⟨left15,right15,mixed15⟩
#print axioms row15
end Knot846.Strict
