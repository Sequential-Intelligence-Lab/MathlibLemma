import Mathlib

/-- In an abelian category, a separator is a generator. -/
lemma IsSeparator.isGenerator
  {C : Type*} [Category C] [Abelian C] {G : C} (hG : IsSeparator G) :
  IsGenerator G := by
  sorry
