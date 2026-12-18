module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left250 : regular 250 0 t0 = true := by decide +kernel
theorem right250 : regular 0 250 t0 = true := by decide +kernel
theorem mixed250 : regular 250 (-3 / 250) t1 = true := by decide +kernel
theorem row250 : Block 250 251 :=
  one (i := 250) ⟨left250,right250,mixed250⟩
#print axioms row250
end Knot846.Strict
