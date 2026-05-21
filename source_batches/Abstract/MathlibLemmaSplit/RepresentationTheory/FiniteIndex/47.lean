import Mathlib

-- 48. `indCoindIso` yields isomorphism of endomorphism rings.
lemma indCoindIso_endRingEquiv
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    End ((Rep.ind S.subtype A)) ≃+* End ((Rep.coind S.subtype A)) := by
  sorry
