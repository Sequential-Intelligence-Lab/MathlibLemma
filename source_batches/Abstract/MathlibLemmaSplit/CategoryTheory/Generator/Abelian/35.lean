import Mathlib

/-- Existence of an injective coseparator implies enough injectives. -/
lemma enoughInjectives_of_injective_coseparator
  {C : Type*} [Category C] [Abelian C] [HasLimits C]
  (G : C) [Injective G] (hG : IsCoseparator G) :
  EnoughInjectives C := by
  sorry
