import Mathlib

lemma Real.summable_nat_rpow_inv_mul_real {p : ℝ} (f : ℕ → ℝ) (hf : Summable f) :
    (Summable fun n : ℕ => ((n : ℝ) ^ p)⁻¹ * f n) ↔ 1 < p := by
  sorry
