module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left148 : regular 148 0 t0 = true := by decide +kernel
theorem right148 : regular 0 148 t0 = true := by decide +kernel
theorem mixed148 : regular 148 (-3 / 148) t1 = true := by decide +kernel
theorem row148 : Block 148 149 :=
  one (i := 148) ⟨left148,right148,mixed148⟩
#print axioms row148
end Knot846.Strict
