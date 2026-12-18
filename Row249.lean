module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left249 : regular 249 0 t0 = true := by decide +kernel
theorem right249 : regular 0 249 t0 = true := by decide +kernel
theorem mixed249 : regular 249 (-3 / 249) t1 = true := by decide +kernel
theorem row249 : Block 249 250 :=
  one (i := 249) ⟨left249,right249,mixed249⟩
#print axioms row249
end Knot846.Strict
