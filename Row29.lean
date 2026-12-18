module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left29 : regular 29 0 t0 = true := by decide +kernel
theorem right29 : regular 0 29 t0 = true := by decide +kernel
theorem mixed29 : regular 29 (-3 / 29) t1 = true := by decide +kernel
theorem row29 : Block 29 30 :=
  one (i := 29) ⟨left29,right29,mixed29⟩
#print axioms row29
end Knot846.Strict
