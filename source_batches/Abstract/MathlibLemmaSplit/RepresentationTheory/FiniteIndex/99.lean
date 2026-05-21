import Mathlib

-- 100. The composite in the other order is the identity.
lemma indCoindNatIso_involutive'
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex] :
    (Rep.indCoindNatIso k S).symm ≪≫ Rep.indCoindNatIso k S =
      Iso.refl _ := by
  sorry
