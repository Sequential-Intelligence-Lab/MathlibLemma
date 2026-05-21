import Mathlib

lemma hasSum_one_div_nat_pow_mul_cos_pi (k : ℕ) (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / (n : ℝ)^(2*k) * Real.cos (Real.pi * n))
      (-(2:ℝ)^(2*k-1) * Real.pi^(2*k) * bernoulli (2*k) / (2*k)!) := by
  sorry
