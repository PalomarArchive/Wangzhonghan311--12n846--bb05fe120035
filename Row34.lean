module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left34 : regular 34 0 t0 = true := by decide +kernel
theorem right34 : regular 0 34 t0 = true := by decide +kernel
theorem mixed34 : regular 34 (-3 / 34) t1 = true := by decide +kernel
theorem row34 : Block 34 35 :=
  one (i := 34) ⟨left34,right34,mixed34⟩
#print axioms row34
end Knot846.Strict
