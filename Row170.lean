module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left170 : regular 170 0 t0 = true := by decide +kernel
theorem right170 : regular 0 170 t0 = true := by decide +kernel
theorem mixed170 : regular 170 (-3 / 170) t1 = true := by decide +kernel
theorem row170 : Block 170 171 :=
  one (i := 170) ⟨left170,right170,mixed170⟩
#print axioms row170
end Knot846.Strict
