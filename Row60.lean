module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left60 : regular 60 0 t0 = true := by decide +kernel
theorem right60 : regular 0 60 t0 = true := by decide +kernel
theorem mixed60 : regular 60 (-3 / 60) t1 = true := by decide +kernel
theorem row60 : Block 60 61 :=
  one (i := 60) ⟨left60,right60,mixed60⟩
#print axioms row60
end Knot846.Strict
