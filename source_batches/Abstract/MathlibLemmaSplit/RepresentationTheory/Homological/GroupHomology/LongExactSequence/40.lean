import Mathlib

lemma groupHomology.δ_zero_of_H_prev_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) (hprev : groupHomology X.X₁ n = 0) :
    groupHomology.δ hX (n + 1) n rfl = 0 := by
  sorry
