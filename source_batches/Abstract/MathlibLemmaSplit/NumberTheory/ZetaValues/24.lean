import Mathlib

lemma hasSum_zeta_nat_Icc (k : ℕ) (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / (n : ℝ)^(2*k))
      ((-1:ℝ)^(k+1) * (2:ℝ)^(2*k-1) * Real.pi^(2*k) * bernoulli (2*k) / (2*k)!) := by
  sorry
