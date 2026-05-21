import Mathlib

lemma groupHomology.map_comp
    {k G H J : Type _} [CommRing k] [Group G] [Group H] [Group J]
    {M : Rep k G} {N : Rep k H} {P : Rep k J}
    (φ₁ : G →* H) (φ₂ : H →* J)
    (f : M ⟶ (Rep.map φ₁).obj N) (g : N ⟶ (Rep.map φ₂).obj P)
    (n : ℕ) :
    groupHomology.map (φ₂.comp φ₁)
        ((Rep.map φ₁).map g ≫ f) n =
      groupHomology.map φ₂ g n ≫ groupHomology.map φ₁ f n := by
  sorry
