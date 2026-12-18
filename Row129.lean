module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left129 : regular 129 0 t0 = true := by decide +kernel
theorem right129 : regular 0 129 t0 = true := by decide +kernel
theorem mixed129 : regular 129 (-3 / 129) t1 = true := by decide +kernel
theorem row129 : Block 129 130 :=
  one (i := 129) ⟨left129,right129,mixed129⟩
#print axioms row129
end Knot846.Strict
