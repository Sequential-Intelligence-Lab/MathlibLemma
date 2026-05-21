import Mathlib

-- 83. Induction passes through direct limits of representations.
lemma ind_commutes_with_colimits
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    (Rep.indFunctor k S.subtype).PreservesColimits := by
  sorry
