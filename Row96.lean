module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left96 : regular 96 0 t0 = true := by decide +kernel
theorem right96 : regular 0 96 t0 = true := by decide +kernel
theorem mixed96 : regular 96 (-3 / 96) t1 = true := by decide +kernel
theorem row96 : Block 96 97 :=
  one (i := 96) ⟨left96,right96,mixed96⟩
#print axioms row96
end Knot846.Strict
