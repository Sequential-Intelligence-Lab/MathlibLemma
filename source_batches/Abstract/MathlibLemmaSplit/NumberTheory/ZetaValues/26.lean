import Mathlib

lemma hasSum_one_div_nat_pow_mul_sin_zero (k : ℕ) (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / (n : ℝ)^(2*k+1) * Real.sin (0)) 0 := by
  sorry
