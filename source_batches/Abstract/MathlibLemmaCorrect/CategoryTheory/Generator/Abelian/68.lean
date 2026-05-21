import Mathlib

/-- In an abelian category, a generator cannot be zero unless the category is trivial. -/
lemma generator_ne_zero_of_nontrivial
  {C : Type*} [Category C] [Abelian C] [Nontrivial C]
  {G : C} (hG : IsGenerator G) :
  G ≠ 0 := by
  sorry
