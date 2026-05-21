import Mathlib

-- 58. Behavior of `indCoindIso` under equivalence of group representations.
lemma indCoindIso_congr_rep_equiv
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    {A B : Rep k S} (e : A ≅ B) :
    (Rep.indCoindIso B).hom =
      (Rep.indFunctor k S.subtype).map e.hom ≫
        (Rep.indCoindIso A).hom ≫
        (Rep.coindFunctor k S.subtype).map e.inv := by
  sorry
