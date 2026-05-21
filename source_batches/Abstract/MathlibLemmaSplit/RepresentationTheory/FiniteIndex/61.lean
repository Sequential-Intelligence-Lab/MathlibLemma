import Mathlib

-- 62. Coinduction from a normal subgroup commutes with quotienting by that subgroup.
lemma coind_normal_quotient_comm
    {k G : Type*} [CommRing k] [Group G]
    {N : Subgroup G} [Normal N] [N.FiniteIndex]
    (A : Rep k N) :
    (Rep.coindFunctor k N.subtype).obj A ≅
      (Rep.inflationFunctor k N).obj
        ((Rep.coindFunctor k (Subgroup.botSubgroup _).subtype).obj A) := by
  sorry
