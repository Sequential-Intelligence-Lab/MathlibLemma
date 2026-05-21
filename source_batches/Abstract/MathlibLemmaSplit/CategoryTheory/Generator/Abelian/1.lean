import Mathlib

/-- In an abelian category, a coseparator is a cogenerator. -/
lemma IsCoseparator.isCogenerator
  {C : Type*} [Category C] [Abelian C] {G : C} (hG : IsCoseparator G) :
  IsCogenerator G := by
  sorry
