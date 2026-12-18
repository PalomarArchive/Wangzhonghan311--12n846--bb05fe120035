module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left131 : regular 131 0 t0 = true := by decide +kernel
theorem right131 : regular 0 131 t0 = true := by decide +kernel
theorem mixed131 : regular 131 (-3 / 131) t1 = true := by decide +kernel
theorem row131 : Block 131 132 :=
  one (i := 131) ⟨left131,right131,mixed131⟩
#print axioms row131
end Knot846.Strict
