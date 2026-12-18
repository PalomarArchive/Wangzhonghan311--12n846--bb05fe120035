module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left202 : regular 202 0 t0 = true := by decide +kernel
theorem right202 : regular 0 202 t0 = true := by decide +kernel
theorem mixed202 : regular 202 (-3 / 202) t1 = true := by decide +kernel
theorem row202 : Block 202 203 :=
  one (i := 202) ⟨left202,right202,mixed202⟩
#print axioms row202
end Knot846.Strict
