module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left72 : regular 72 0 t0 = true := by decide +kernel
theorem right72 : regular 0 72 t0 = true := by decide +kernel
theorem mixed72 : regular 72 (-3 / 72) t1 = true := by decide +kernel
theorem row72 : Block 72 73 :=
  one (i := 72) ⟨left72,right72,mixed72⟩
#print axioms row72
end Knot846.Strict
