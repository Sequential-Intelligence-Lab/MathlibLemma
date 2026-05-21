import Mathlib

lemma Action.Hom.isIso_of_comp_left_cancel
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} (f : M ⟶ N) (g : N ⟶ K)
    (hg : IsIso g) (h : ∀ (h₁ h₂ : K ⟶ M), g ≫ h₁ = g ≫ h₂ → h₁ = h₂)
    (inv : K ⟶ M) (h₁ : f ≫ g ≫ inv = 𝟙 M) (h₂ : g ≫ inv ≫ f = 𝟙 N) :
    IsIso f := by
  sorry
