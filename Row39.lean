module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left39 : regular 39 0 t0 = true := by decide +kernel
theorem right39 : regular 0 39 t0 = true := by decide +kernel
theorem mixed39 : regular 39 (-3 / 39) t1 = true := by decide +kernel
theorem row39 : Block 39 40 :=
  one (i := 39) ⟨left39,right39,mixed39⟩
#print axioms row39
end Knot846.Strict
