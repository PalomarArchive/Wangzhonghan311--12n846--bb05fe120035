module
import all Init.Data.Array.Basic
public import Knot846.Data
@[expose] public section
namespace Knot846
set_option maxRecDepth 16000 in
set_option maxHeartbeats 16000000 in
theorem trivialSimpleRoot : simple 0 0 t0 = true := by decide +kernel
end Knot846
