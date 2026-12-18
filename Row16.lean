module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left16 : regular 16 0 t0 = true := by decide +kernel
theorem right16 : regular 0 16 t0 = true := by decide +kernel
theorem mixed16 : regular 16 (-3 / 16) t1 = true := by decide +kernel
theorem row16 : Block 16 17 :=
  one (i := 16) ⟨left16,right16,mixed16⟩
#print axioms row16
end Knot846.Strict
