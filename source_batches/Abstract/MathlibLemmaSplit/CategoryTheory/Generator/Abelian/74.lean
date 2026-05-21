import Mathlib

/-- A separator which is injective and projective is both generator and cogenerator. -/
lemma IsSeparator.injective_projective_generator_cogenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsSeparator G) [Injective G] [Projective G] :
  IsGenerator G ∧ IsCogenerator G := by
  sorry
