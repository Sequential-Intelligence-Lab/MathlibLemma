import Mathlib

lemma Action.Hom.comp_eq_of_hom_comp_eq
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} {f₁ f₂ : M ⟶ N} (g : N ⟶ K)
    (h : f₁.hom ≫ g.hom = f₂.hom ≫ g.hom) :
    f₁ ≫ g = f₂ ≫ g := by
  sorry
