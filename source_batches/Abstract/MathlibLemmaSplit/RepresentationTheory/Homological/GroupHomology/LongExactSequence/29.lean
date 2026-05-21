import Mathlib

lemma groupHomology.δ_respects_iso_X₃
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (e : X.X₃ ≅ X.X₃) (n : ℕ) :
    groupHomology.map (MonoidHom.id G) e.hom (n + 1) ≫
      groupHomology.δ hX (n + 1) n rfl =
    groupHomology.δ hX (n + 1) n rfl := by
  sorry
