import Mathlib

lemma Action.Hom.comp_eq_iff
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} {f₁ f₂ : M ⟶ N} (g : N ⟶ K)
    [IsIso g] :
    f₁ ≫ g = f₂ ≫ g ↔ f₁ = f₂ := by
  sorry
