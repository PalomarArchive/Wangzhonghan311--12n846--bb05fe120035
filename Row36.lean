module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left36 : regular 36 0 t0 = true := by decide +kernel
theorem right36 : regular 0 36 t0 = true := by decide +kernel
theorem mixed36 : regular 36 (-3 / 36) t1 = true := by decide +kernel
theorem row36 : Block 36 37 :=
  one (i := 36) ⟨left36,right36,mixed36⟩
#print axioms row36
end Knot846.Strict
