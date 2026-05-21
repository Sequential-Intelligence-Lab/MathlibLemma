import Mathlib

lemma groupHomology.δ1_of_split_epi
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (r : X.X₃ ⟶ X.X₂) (hr : r ≫ X.g = 𝟙 _) :
    groupHomology.δ hX 2 1 rfl = 0 := by
  sorry
