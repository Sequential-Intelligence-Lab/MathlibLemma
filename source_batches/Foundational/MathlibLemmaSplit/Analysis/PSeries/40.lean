import Mathlib

lemma Real.summable_one_div_int_pow_pos {p : ℕ} (hp : 1 < p) :
    Summable (fun n : ℤ => 1 / (n : ℝ) ^ p) := by
  sorry
