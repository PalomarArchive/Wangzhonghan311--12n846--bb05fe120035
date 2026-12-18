module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left203 : regular 203 0 t0 = true := by decide +kernel
theorem right203 : regular 0 203 t0 = true := by decide +kernel
theorem mixed203 : regular 203 (-3 / 203) t1 = true := by decide +kernel
theorem row203 : Block 203 204 :=
  one (i := 203) ⟨left203,right203,mixed203⟩
#print axioms row203
end Knot846.Strict
