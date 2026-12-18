module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left226 : regular 226 0 t0 = true := by decide +kernel
theorem right226 : regular 0 226 t0 = true := by decide +kernel
theorem mixed226 : regular 226 (-3 / 226) t1 = true := by decide +kernel
theorem row226 : Block 226 227 :=
  one (i := 226) ⟨left226,right226,mixed226⟩
#print axioms row226
end Knot846.Strict
