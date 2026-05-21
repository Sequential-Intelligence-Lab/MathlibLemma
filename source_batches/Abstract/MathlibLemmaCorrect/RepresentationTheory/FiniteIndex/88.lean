import Mathlib

-- 89. `indCoindIso` is compatible with taking opposite modules.
lemma indCoindIso_opposite
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    (Rep.indCoindIso Aᵐᵒᵖ).symm =
      ((Rep.indCoindIso A).op) := by
  sorry
