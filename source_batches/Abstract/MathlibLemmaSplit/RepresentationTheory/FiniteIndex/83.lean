import Mathlib

-- 84. Coinduction preserves limits of representations.
lemma coind_commutes_with_limits
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    (Rep.coindFunctor k S.subtype).PreservesLimits := by
  sorry
