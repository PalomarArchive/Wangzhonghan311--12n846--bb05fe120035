module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left273 : regular 273 0 t0 = true := by decide +kernel
theorem right273 : regular 0 273 t0 = true := by decide +kernel
theorem mixed273 : regular 273 (-3 / 273) t1 = true := by decide +kernel
theorem row273 : Block 273 274 :=
  one (i := 273) ⟨left273,right273,mixed273⟩
#print axioms row273
end Knot846.Strict
