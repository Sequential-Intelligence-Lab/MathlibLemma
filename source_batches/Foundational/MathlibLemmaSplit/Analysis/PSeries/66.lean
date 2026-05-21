import Mathlib

lemma Real.summable_one_div_int_pow_shift {p : ℕ} (hp : 1 < p) (k : ℤ) :
    Summable fun n : ℤ => 1 / (n + k : ℝ) ^ p := by
  sorry
