module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left24 : regular 24 0 t0 = true := by decide +kernel
theorem right24 : regular 0 24 t0 = true := by decide +kernel
theorem mixed24 : regular 24 (-3 / 24) t1 = true := by decide +kernel
theorem row24 : Block 24 25 :=
  one (i := 24) ⟨left24,right24,mixed24⟩
#print axioms row24
end Knot846.Strict
