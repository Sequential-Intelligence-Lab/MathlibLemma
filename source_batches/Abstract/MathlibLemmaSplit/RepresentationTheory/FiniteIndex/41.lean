import Mathlib

-- 42. Under finite index, induction is exact.
lemma indFunctor_exact
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} [S.FiniteIndex] :
    (Rep.indFunctor k S.subtype).IsExact := by
  sorry
