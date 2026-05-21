import Mathlib

lemma groupHomology.δ0_of_split_mono
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (s : X.X₁ ⟶ X.X₂) (hs : X.f ≫ s = 𝟙 _) :
    groupHomology.δ hX 1 0 rfl = 0 := by
  sorry
