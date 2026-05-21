import Mathlib

lemma groupHomology.δ1_square_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X) :
    groupHomology.δ hX 2 1 rfl ≫
      groupHomology.δ hX 1 0 rfl = 0 := by
  sorry
