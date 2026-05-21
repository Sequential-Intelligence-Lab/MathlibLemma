import Mathlib

lemma groupHomology.δ1_apply_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) :
    groupHomology.δ hX 2 1 rfl 0 = 0 := by
  sorry
