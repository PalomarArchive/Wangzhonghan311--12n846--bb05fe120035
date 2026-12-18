module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left149 : regular 149 0 t0 = true := by decide +kernel
theorem right149 : regular 0 149 t0 = true := by decide +kernel
theorem mixed149 : regular 149 (-3 / 149) t1 = true := by decide +kernel
theorem row149 : Block 149 150 :=
  one (i := 149) ⟨left149,right149,mixed149⟩
#print axioms row149
end Knot846.Strict
