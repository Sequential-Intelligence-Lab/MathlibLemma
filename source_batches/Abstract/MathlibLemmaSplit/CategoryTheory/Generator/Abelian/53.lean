import Mathlib

/-- If `G` is a generator and `C` has enough injectives, `G` embeds into an injective generator. -/
lemma exists_mono_to_injective_generator
  {C : Type*} [Category C] [Abelian C] [HasLimits C] [EnoughInjectives C]
  {G : C} (hG : IsGenerator G) :
  ∃ (E : C), Injective E ∧ IsGenerator E ∧ ∃ f : G ⟶ E, Mono f := by
  sorry
