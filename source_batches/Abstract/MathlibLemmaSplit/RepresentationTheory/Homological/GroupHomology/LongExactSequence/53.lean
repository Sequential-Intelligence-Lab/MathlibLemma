import Mathlib

lemma groupHomology.δ_eq_δ_of_isomorphic_sequences
    {k G : Type _} [CommRing k] [Group G]
    {X Y : ShortComplex (Rep k G)}
    (hX : ShortExact X) (hY : ShortExact Y)
    (φ₁ : X.X₁ ≅ Y.X₁) (φ₂ : X.X₂ ≅ Y.X₂) (φ₃ : X.X₃ ≅ Y.X₃)
    (hf : φ₁.hom ≫ Y.f = X.f ≫ φ₂.hom)
    (hg : φ₂.hom ≫ Y.g = X.g ≫ φ₃.hom)
    (n : ℕ) :
    groupHomology.δ hX (n + 1) n rfl =
      groupHomology.map (MonoidHom.id G) φ₃.inv (n + 1) ≫
      groupHomology.δ hY (n + 1) n rfl ≫
      groupHomology.map (MonoidHom.id G) φ₁.hom n := by
  sorry
