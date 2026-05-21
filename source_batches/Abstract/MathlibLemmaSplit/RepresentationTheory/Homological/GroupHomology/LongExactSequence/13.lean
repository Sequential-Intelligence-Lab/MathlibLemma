import Mathlib

lemma groupHomology.δ_comp_iso_left
    {k G : Type _} [CommRing k] [Group G]
    {X Y : ShortComplex (Rep k G)} (hX : ShortExact X)
    (e₁ : X.X₁ ≅ Y.X₁) (e₂ : X.X₂ ≅ Y.X₂) (e₃ : X.X₃ ≅ Y.X₃)
    (i j : ℕ) (hij : j + 1 = i) :
    groupHomology.δ hX i j hij ≫
        groupHomology.map (MonoidHom.id G) e₁.hom j =
      groupHomology.map (MonoidHom.id G) e₃.hom i ≫
        groupHomology.δ
          (by admit : ShortExact
            (ShortComplex.mk _ _)) i j hij := by
  sorry
