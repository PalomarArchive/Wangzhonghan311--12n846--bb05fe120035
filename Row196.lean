module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left196 : regular 196 0 t0 = true := by decide +kernel
theorem right196 : regular 0 196 t0 = true := by decide +kernel
theorem mixed196 : regular 196 (-3 / 196) t1 = true := by decide +kernel
theorem row196 : Block 196 197 :=
  one (i := 196) ⟨left196,right196,mixed196⟩
#print axioms row196
end Knot846.Strict
