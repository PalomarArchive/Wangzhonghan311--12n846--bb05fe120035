module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left185 : regular 185 0 t0 = true := by decide +kernel
theorem right185 : regular 0 185 t0 = true := by decide +kernel
theorem mixed185 : regular 185 (-3 / 185) t1 = true := by decide +kernel
theorem row185 : Block 185 186 :=
  one (i := 185) ⟨left185,right185,mixed185⟩
#print axioms row185
end Knot846.Strict
