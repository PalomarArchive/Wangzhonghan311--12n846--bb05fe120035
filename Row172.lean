module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left172 : regular 172 0 t0 = true := by decide +kernel
theorem right172 : regular 0 172 t0 = true := by decide +kernel
theorem mixed172 : regular 172 (-3 / 172) t1 = true := by decide +kernel
theorem row172 : Block 172 173 :=
  one (i := 172) ⟨left172,right172,mixed172⟩
#print axioms row172
end Knot846.Strict
