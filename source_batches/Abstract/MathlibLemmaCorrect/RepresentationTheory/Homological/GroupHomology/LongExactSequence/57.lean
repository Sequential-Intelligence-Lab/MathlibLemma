import Mathlib

lemma groupHomology.δ_is_linear
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ) :
    IsLinearMap k
      (groupHomology.δ hX (n + 1) n rfl) := by
  sorry
