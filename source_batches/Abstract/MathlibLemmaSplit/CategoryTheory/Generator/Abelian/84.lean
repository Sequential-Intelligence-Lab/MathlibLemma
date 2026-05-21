import Mathlib

/-- An injective separator is an injective cogenerator. -/
lemma IsSeparator.injective_isInjectiveCogenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} [Injective G] (hG : IsSeparator G) :
  Injective G ∧ IsCogenerator G := by
  sorry
