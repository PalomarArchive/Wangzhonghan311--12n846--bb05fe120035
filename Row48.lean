module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left48 : regular 48 0 t0 = true := by decide +kernel
theorem right48 : regular 0 48 t0 = true := by decide +kernel
theorem mixed48 : regular 48 (-3 / 48) t1 = true := by decide +kernel
theorem row48 : Block 48 49 :=
  one (i := 48) ⟨left48,right48,mixed48⟩
#print axioms row48
end Knot846.Strict
