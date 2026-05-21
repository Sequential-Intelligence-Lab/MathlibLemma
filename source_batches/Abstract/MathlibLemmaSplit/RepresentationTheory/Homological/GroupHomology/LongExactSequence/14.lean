import Mathlib

lemma groupHomology.δ_zero_of_split
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (s : X.X₂ ⟶ X.X₁) (hs : s ≫ X.f = 𝟙 _) :
    ∀ i j hij, groupHomology.δ hX i j hij = 0 := by
  sorry
