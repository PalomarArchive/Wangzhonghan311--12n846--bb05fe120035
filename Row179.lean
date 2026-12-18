module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left179 : regular 179 0 t0 = true := by decide +kernel
theorem right179 : regular 0 179 t0 = true := by decide +kernel
theorem mixed179 : regular 179 (-3 / 179) t1 = true := by decide +kernel
theorem row179 : Block 179 180 :=
  one (i := 179) ⟨left179,right179,mixed179⟩
#print axioms row179
end Knot846.Strict
