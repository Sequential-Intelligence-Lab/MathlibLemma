import Mathlib

lemma Real.not_summable_one_div_int_pow_le_one {p : ℕ} (hp : p ≤ 1) :
    ¬ Summable (fun n : ℤ => 1 / (n : ℝ) ^ p) := by
  sorry
