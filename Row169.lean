module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left169 : regular 169 0 t0 = true := by decide +kernel
theorem right169 : regular 0 169 t0 = true := by decide +kernel
theorem mixed169 : regular 169 (-3 / 169) t1 = true := by decide +kernel
theorem row169 : Block 169 170 :=
  one (i := 169) ⟨left169,right169,mixed169⟩
#print axioms row169
end Knot846.Strict
