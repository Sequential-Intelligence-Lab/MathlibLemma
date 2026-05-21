import Mathlib

lemma groupHomology.δ_congr
    {k G : Type _} [CommRing k] [Group G]
    {X Y : ShortComplex (Rep k G)} (hX : ShortExact X) (hY : ShortExact Y)
    (e₁ : X.X₁ ≅ Y.X₁) (e₂ : X.X₂ ≅ Y.X₂) (e₃ : X.X₃ ≅ Y.X₃)
    (hf : e₁.hom ≫ Y.f = X.f ≫ e₂.hom)
    (hg : e₂.hom ≫ Y.g = X.g ≫ e₃.hom)
    (i j : ℕ) (hij : j + 1 = i) :
    groupHomology.map (MonoidHom.id G) e₃.hom i ≫
        groupHomology.δ hY i j hij =
      groupHomology.δ hX i j hij ≫
        groupHomology.map (MonoidHom.id G) e₁.hom j := by
  sorry
