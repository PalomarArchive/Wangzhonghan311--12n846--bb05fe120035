module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left64 : regular 64 0 t0 = true := by decide +kernel
theorem right64 : regular 0 64 t0 = true := by decide +kernel
theorem mixed64 : regular 64 (-3 / 64) t1 = true := by decide +kernel
theorem row64 : Block 64 65 :=
  one (i := 64) ⟨left64,right64,mixed64⟩
#print axioms row64
end Knot846.Strict
