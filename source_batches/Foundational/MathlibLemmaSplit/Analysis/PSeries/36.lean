import Mathlib

lemma Real.summable_nat_pow_inv_pos {p : ℕ} (hp : 1 < p) :
    Summable (fun n : ℕ => ((n : ℝ) ^ p)⁻¹) := by
  sorry
