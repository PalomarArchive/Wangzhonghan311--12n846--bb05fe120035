module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left31 : regular 31 0 t0 = true := by decide +kernel
theorem right31 : regular 0 31 t0 = true := by decide +kernel
theorem mixed31 : regular 31 (-3 / 31) t1 = true := by decide +kernel
theorem row31 : Block 31 32 :=
  one (i := 31) ⟨left31,right31,mixed31⟩
#print axioms row31
end Knot846.Strict
