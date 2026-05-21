import Mathlib

lemma groupHomology.δ_iterated_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ) :
    groupHomology.δ hX (n + 2) (n + 1) rfl ≫
      groupHomology.δ hX (n + 1) n rfl = 0 := by
  sorry
