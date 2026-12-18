module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left83 : regular 83 0 t0 = true := by decide +kernel
theorem right83 : regular 0 83 t0 = true := by decide +kernel
theorem mixed83 : regular 83 (-3 / 83) t1 = true := by decide +kernel
theorem row83 : Block 83 84 :=
  one (i := 83) ⟨left83,right83,mixed83⟩
#print axioms row83
end Knot846.Strict
