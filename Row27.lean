module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left27 : regular 27 0 t0 = true := by decide +kernel
theorem right27 : regular 0 27 t0 = true := by decide +kernel
theorem mixed27 : regular 27 (-3 / 27) t1 = true := by decide +kernel
theorem row27 : Block 27 28 :=
  one (i := 27) ⟨left27,right27,mixed27⟩
#print axioms row27
end Knot846.Strict
