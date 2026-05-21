import Mathlib

-- 20. `indCoindIso` is trivial for index-one subgroups.
lemma indCoindIso_subsingleton_index
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    [Subsingleton (QuotientGroup.quotient S)] [S.FiniteIndex]
    (A : Rep k S) :
    Rep.indCoindIso A =
      Iso.refl _ := by
  sorry
