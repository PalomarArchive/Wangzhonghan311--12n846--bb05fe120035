module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left208 : regular 208 0 t0 = true := by decide +kernel
theorem right208 : regular 0 208 t0 = true := by decide +kernel
theorem mixed208 : regular 208 (-3 / 208) t1 = true := by decide +kernel
theorem row208 : Block 208 209 :=
  one (i := 208) ⟨left208,right208,mixed208⟩
#print axioms row208
end Knot846.Strict
