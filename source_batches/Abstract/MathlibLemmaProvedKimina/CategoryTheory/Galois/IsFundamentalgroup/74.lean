import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Set

-- 75
theorem PreGaloisCategory.IsFundamentalGroup.aut_compact_uniformSpace
    (G : Type*) [UniformSpace G] :
    IsCompact (univ : Set G) := by
  apply isCompact_univ_iff.mpr
  sorry