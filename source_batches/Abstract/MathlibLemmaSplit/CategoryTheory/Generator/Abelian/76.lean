import Mathlib

/-- In an abelian category with enough injectives, every object admits an essential
monomorphism into an injective object. -/
lemma exists_essential_mono_to_injective
  {C : Type*} [Category C] [Abelian C] [HasLimits C] [EnoughInjectives C]
  (X : C) :
  ∃ (E : C) (hE : Injective E) (f : X ⟶ E), Mono f ∧ IsEssentialMono f := by
  sorry
