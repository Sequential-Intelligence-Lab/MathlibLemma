import Mathlib

-- 79. Equivalence of categories between representations where induction and coinduction are inverse.
lemma ind_coind_equiv_of_group_finite
    {k G : Type*} [Field k] [Group G] [Fintype G]
    (S : Subgroup G) [Fintype S] [S.FiniteIndex] :
    (Rep.indFunctor k S.subtype) ⋙ (Rep.coindFunctor k S.subtype) ≅
      𝟭 _ := by
  sorry
