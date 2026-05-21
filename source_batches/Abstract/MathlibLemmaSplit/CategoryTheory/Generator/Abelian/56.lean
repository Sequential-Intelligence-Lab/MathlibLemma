import Mathlib

/-- In an abelian category, a cogenerator which is projective is a generator. -/
lemma IsCogenerator.projective_isGenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsCogenerator G) [Projective G] :
  IsGenerator G := by
  sorry
