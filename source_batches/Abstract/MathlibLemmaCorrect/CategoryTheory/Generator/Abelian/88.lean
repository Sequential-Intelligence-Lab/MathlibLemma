import Mathlib

/-- In a Grothendieck abelian category, any generator contains an injective generator
as an essential extension. -/
lemma exists_injective_generator_over_generator
  {C : Type*} [Category C] [Abelian C] [Grothendieck C]
  {G : C} (hG : IsGenerator G) :
  ∃ (E : C), Injective E ∧ IsGenerator E ∧ ∃ (f : G ⟶ E), IsEssentialMono f := by
  sorry
