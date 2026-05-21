import Mathlib

lemma Action.ρ_mul_hom_ext {V : Type*} [Category V]
    {G : Type*} [Monoid G] {A : Action V G}
    {f₁ f₂ : G →* End A.V} (h : ∀ g, f₁ g = f₂ g) :
    f₁ = f₂ := by
  sorry
