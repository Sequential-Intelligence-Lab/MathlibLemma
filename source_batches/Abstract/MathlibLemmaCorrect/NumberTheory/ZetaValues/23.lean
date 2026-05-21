import Mathlib

lemma zeta_even_eq_bernoulli' (k : ℕ) (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / (n : ℝ)^(2*k))
      ((-1)^ (k+1) * 2^(2*k-1) * Real.pi^(2*k) * bernoulli (2*k) / (2*k)!) := by
  sorry
