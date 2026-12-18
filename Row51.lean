module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left51 : regular 51 0 t0 = true := by decide +kernel
theorem right51 : regular 0 51 t0 = true := by decide +kernel
theorem mixed51 : regular 51 (-3 / 51) t1 = true := by decide +kernel
theorem row51 : Block 51 52 :=
  one (i := 51) ⟨left51,right51,mixed51⟩
#print axioms row51
end Knot846.Strict
