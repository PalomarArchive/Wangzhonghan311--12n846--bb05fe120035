module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left123 : regular 123 0 t0 = true := by decide +kernel
theorem right123 : regular 0 123 t0 = true := by decide +kernel
theorem mixed123 : regular 123 (-3 / 123) t1 = true := by decide +kernel
theorem row123 : Block 123 124 :=
  one (i := 123) ⟨left123,right123,mixed123⟩
#print axioms row123
end Knot846.Strict
