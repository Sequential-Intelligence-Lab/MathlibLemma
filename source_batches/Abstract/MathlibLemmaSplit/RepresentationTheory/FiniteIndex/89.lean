import Mathlib

-- 90. Induction and coinduction are isomorphic as functors, not just pointwise.
lemma ind_coind_functor_iso
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex] :
    Rep.indFunctor k S.subtype ≅
      Rep.coindFunctor k S.subtype := by
  sorry
