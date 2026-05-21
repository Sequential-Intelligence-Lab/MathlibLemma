import Mathlib

/-- A generator which is injective is an injective coseparator
in a complete abelian category with enough injectives. -/
lemma IsGenerator.injective_isCoseparator
  {C : Type*} [Category C] [Abelian C] [HasLimits C] [EnoughInjectives C]
  {G : C} (hG : IsGenerator G) [Injective G] :
  IsCoseparator G := by
  sorry
