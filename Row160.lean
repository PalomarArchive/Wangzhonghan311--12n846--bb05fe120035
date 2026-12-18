module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left160 : regular 160 0 t0 = true := by decide +kernel
theorem right160 : regular 0 160 t0 = true := by decide +kernel
theorem mixed160 : regular 160 (-3 / 160) t1 = true := by decide +kernel
theorem row160 : Block 160 161 :=
  one (i := 160) ⟨left160,right160,mixed160⟩
#print axioms row160
end Knot846.Strict
