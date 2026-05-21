import Mathlib

/-- In an abelian category, if there exists an injective separator, then the category has enough
injectives. -/
lemma enoughInjectives_of_injective_separator
  {C : Type*} [Category C] [Abelian C] [HasLimits C]
  (G : C) [Injective G] (hG : IsSeparator G) :
  EnoughInjectives C := by
  sorry
