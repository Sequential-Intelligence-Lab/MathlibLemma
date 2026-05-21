import Mathlib

-- 61. Induction from a normal subgroup commutes with quotienting by that subgroup.
lemma ind_normal_quotient_comm
    {k G : Type*} [CommRing k] [Group G]
    {N : Subgroup G} [Normal N] [N.FiniteIndex]
    (A : Rep k N) :
    (Rep.indFunctor k N.subtype).obj A ≅
      (Rep.inflationFunctor k N).obj
        ((Rep.indFunctor k (Subgroup.botSubgroup _).subtype).obj A) := by
  sorry
