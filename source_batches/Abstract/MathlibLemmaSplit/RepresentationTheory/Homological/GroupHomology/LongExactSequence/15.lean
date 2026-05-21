import Mathlib

lemma groupHomology.δ_eq_zero_of_exact_middle
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) (h : groupHomology X.X₂ n = 0) :
    groupHomology.δ hX (n + 1) n rfl = 0 := by
  sorry
