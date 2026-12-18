module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left84 : regular 84 0 t0 = true := by decide +kernel
theorem right84 : regular 0 84 t0 = true := by decide +kernel
theorem mixed84 : regular 84 (-3 / 84) t1 = true := by decide +kernel
theorem row84 : Block 84 85 :=
  one (i := 84) ⟨left84,right84,mixed84⟩
#print axioms row84
end Knot846.Strict
