import Mathlib

lemma groupHomology.δ_naturality_shortExact
    {k G : Type _} [CommRing k] [Group G]
    {X Y : ShortComplex (Rep k G)} (hX : ShortExact X) (hY : ShortExact Y)
    (φ : X ⟶ Y) (hφ : φ.IsIso)
    {i j : ℕ} (hij : j + 1 = i) :
    groupHomology.δ hX i j hij ≫
        groupHomology.map (MonoidHom.id G) φ.τ₁ i =
      groupHomology.map (MonoidHom.id G) φ.τ₃ j ≫
        groupHomology.δ hY i j hij := by
  sorry
