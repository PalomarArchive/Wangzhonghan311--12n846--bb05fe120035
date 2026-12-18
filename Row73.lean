module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left73 : regular 73 0 t0 = true := by decide +kernel
theorem right73 : regular 0 73 t0 = true := by decide +kernel
theorem mixed73 : regular 73 (-3 / 73) t1 = true := by decide +kernel
theorem row73 : Block 73 74 :=
  one (i := 73) ⟨left73,right73,mixed73⟩
#print axioms row73
end Knot846.Strict
