import Mathlib

/-- In an abelian category with enough injectives, every object admits a monomorphism
into an injective coseparator. -/
lemma exists_mono_to_injective_coseparator
  {C : Type*} [Category C] [Abelian C] [HasLimits C] [EnoughInjectives C]
  (G : C) (hG : IsSeparator G) (X : C) :
  ∃ (E : C) (hE : Injective E) (hC : IsCoseparator E) (f : X ⟶ E), Mono f := by
  sorry
