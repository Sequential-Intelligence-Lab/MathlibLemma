import Mathlib

lemma Real.log_pow_le (x : ℝ) {n : ℕ} (hx : 0 ≤ x) (hn : 1 ≤ n) :
    Real.log (x ^ n) ≤ n * Real.log x := by
  sorry
