import Mathlib

lemma groupHomology.δ_respects_iso_X₁
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (e : X.X₁ ≅ X.X₁) (n : ℕ) :
    groupHomology.δ hX (n + 1) n rfl ≫
      groupHomology.map (MonoidHom.id G) e.hom n =
    groupHomology.δ hX (n + 1) n rfl := by
  sorry
