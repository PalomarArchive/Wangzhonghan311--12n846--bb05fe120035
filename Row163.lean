module
import all Init.Data.Array.Basic
public import Split
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem left163 : regular 163 0 t0 = true := by decide +kernel
theorem right163 : regular 0 163 t0 = true := by decide +kernel
theorem mixed163 : regular 163 (-3 / 163) t1 = true := by decide +kernel
theorem row163 : Block 163 164 :=
  one (i := 163) ⟨left163,right163,mixed163⟩
#print axioms row163
end Knot846.Strict
