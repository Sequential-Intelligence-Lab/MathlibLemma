import Mathlib

lemma groupHomology.δ_natural_in_n
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n m : ℕ) (h : n = m) :
    groupHomology.δ hX (n + 1) n rfl =
      groupHomology.δ hX (m + 1) m rfl := by
  sorry
