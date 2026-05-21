import Mathlib

/-- In an abelian category, every object admits an injective resolution of length 2
if there is an injective coseparator. -/
lemma exists_injective_resolution_length_two
  {C : Type*} [Category C] [Abelian C] [HasLimits C]
  (G : C) [Injective G] (hG : IsCoseparator G) (X : C) :
  ∃ (I₀ I₁ : C) (f₀ : X ⟶ I₀) (f₁ : I₀ ⟶ I₁),
    Injective I₀ ∧ Injective I₁ ∧ Mono f₀ ∧ Exact f₀ f₁ := by
  sorry
