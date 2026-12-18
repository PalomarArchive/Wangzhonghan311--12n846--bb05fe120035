module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left173 : regular 173 0 t0 = true := by decide +kernel
theorem right173 : regular 0 173 t0 = true := by decide +kernel
theorem mixed173 : regular 173 (-3 / 173) t1 = true := by decide +kernel
theorem row173 : Block 173 174 :=
  one (i := 173) ⟨left173,right173,mixed173⟩
#print axioms row173
end Knot846.Strict
