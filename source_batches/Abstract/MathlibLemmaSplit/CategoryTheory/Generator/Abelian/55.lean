import Mathlib

/-- In an abelian category, a generator which is injective is a cogenerator. -/
lemma IsGenerator.injective_isCogenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsGenerator G) [Injective G] :
  IsCogenerator G := by
  sorry
