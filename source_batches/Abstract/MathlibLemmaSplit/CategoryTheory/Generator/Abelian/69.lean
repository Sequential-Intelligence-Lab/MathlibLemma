import Mathlib

/-- In an abelian category, a cogenerator cannot be zero unless the category is trivial. -/
lemma cogenerator_ne_zero_of_nontrivial
  {C : Type*} [Category C] [Abelian C] [Nontrivial C]
  {G : C} (hG : IsCogenerator G) :
  G ≠ 0 := by
  sorry
