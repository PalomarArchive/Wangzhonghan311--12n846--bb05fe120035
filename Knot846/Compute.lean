module

import all Init.Data.Array.Basic
public import Knot846.Data

@[expose] public section

/-! The integer presentation determinant. The character table is checked separately. -/
namespace Knot846

set_option maxRecDepth 6000 in
set_option maxHeartbeats 1600000 in
theorem cover_checked : runPacked (·⁻¹) coverQ = some (-491401) := by decide +kernel
end Knot846
