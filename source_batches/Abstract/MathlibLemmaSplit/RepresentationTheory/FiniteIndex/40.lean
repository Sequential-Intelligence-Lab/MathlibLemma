import Mathlib

-- 41. Under finite index, coinduction is exact.
lemma coindFunctor_exact
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} [S.FiniteIndex] :
    (Rep.coindFunctor k S.subtype).IsExact := by
  sorry
