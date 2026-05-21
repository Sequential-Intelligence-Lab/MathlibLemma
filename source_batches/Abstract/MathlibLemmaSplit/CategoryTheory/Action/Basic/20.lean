import Mathlib

lemma Action.Hom.eq_of_comp_eq
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} {f₁ f₂ : M ⟶ N} (g : N ⟶ K)
    (hg : ∀ h, g.hom ≫ h = 0 → h = 0)
    (h : f₁ ≫ g = f₂ ≫ g) :
    f₁ = f₂ := by
  sorry
