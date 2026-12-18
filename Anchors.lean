module
import all Init.Data.Array.Basic
public import OddRoot
@[expose] public section
namespace Knot846.Strict
set_option maxRecDepth 16000
set_option maxHeartbeats 16000000
theorem mixedRoot : simple 1 3 t1 = true := by decide +kernel
theorem zeroRegular : regular 0 0 t1 = true := by decide +kernel
end Knot846.Strict
