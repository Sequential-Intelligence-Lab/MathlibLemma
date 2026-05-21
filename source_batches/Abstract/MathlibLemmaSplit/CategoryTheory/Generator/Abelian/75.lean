import Mathlib

/-- A coseparator which is injective and projective is both generator and cogenerator. -/
lemma IsCoseparator.injective_projective_generator_cogenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsCoseparator G) [Injective G] [Projective G] :
  IsGenerator G ∧ IsCogenerator G := by
  sorry
