import Mathlib

-- 99. The composite of `indCoindNatIso` with itself is the identity natural isomorphism.
lemma indCoindNatIso_involutive
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex] :
    Rep.indCoindNatIso k S ≪≫ (Rep.indCoindNatIso k S).symm =
      Iso.refl _ := by
  sorry
