module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left279 : regular 279 0 t0 = true := by decide +kernel
theorem right279 : regular 0 279 t0 = true := by decide +kernel
theorem mixed279 : regular 279 (-3 / 279) t1 = true := by decide +kernel
theorem row279 : Block 279 280 :=
  one (i := 279) ⟨left279,right279,mixed279⟩
#print axioms row279
end Knot846.Strict
