module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left49 : regular 49 0 t0 = true := by decide +kernel
theorem right49 : regular 0 49 t0 = true := by decide +kernel
theorem mixed49 : regular 49 (-3 / 49) t1 = true := by decide +kernel
theorem row49 : Block 49 50 :=
  one (i := 49) ⟨left49,right49,mixed49⟩
#print axioms row49
end Knot846.Strict
