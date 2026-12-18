module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left53 : regular 53 0 t0 = true := by decide +kernel
theorem right53 : regular 0 53 t0 = true := by decide +kernel
theorem mixed53 : regular 53 (-3 / 53) t1 = true := by decide +kernel
theorem row53 : Block 53 54 :=
  one (i := 53) ⟨left53,right53,mixed53⟩
#print axioms row53
end Knot846.Strict
