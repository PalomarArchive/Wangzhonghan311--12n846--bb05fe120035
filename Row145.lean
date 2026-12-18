module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left145 : regular 145 0 t0 = true := by decide +kernel
theorem right145 : regular 0 145 t0 = true := by decide +kernel
theorem mixed145 : regular 145 (-3 / 145) t1 = true := by decide +kernel
theorem row145 : Block 145 146 :=
  one (i := 145) ⟨left145,right145,mixed145⟩
#print axioms row145
end Knot846.Strict
