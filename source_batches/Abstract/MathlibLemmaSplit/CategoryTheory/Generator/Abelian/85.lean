import Mathlib

/-- A projective coseparator is a projective generator. -/
lemma IsCoseparator.projective_isProjectiveGenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} [Projective G] (hG : IsCoseparator G) :
  Projective G ∧ IsGenerator G := by
  sorry
