module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left32 : regular 32 0 t0 = true := by decide +kernel
theorem right32 : regular 0 32 t0 = true := by decide +kernel
theorem mixed32 : regular 32 (-3 / 32) t1 = true := by decide +kernel
theorem row32 : Block 32 33 :=
  one (i := 32) ⟨left32,right32,mixed32⟩
#print axioms row32
end Knot846.Strict
