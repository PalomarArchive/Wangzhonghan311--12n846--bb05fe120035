module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left282 : regular 282 0 t0 = true := by decide +kernel
theorem right282 : regular 0 282 t0 = true := by decide +kernel
theorem mixed282 : regular 282 (-3 / 282) t1 = true := by decide +kernel
theorem row282 : Block 282 283 :=
  one (i := 282) ⟨left282,right282,mixed282⟩
#print axioms row282
end Knot846.Strict
