import Mathlib

lemma hasSum_zeta_nat_complex (k : ℕ) (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / (n : ℂ)^(2*k))
      ((-1:ℂ)^(k+1) * (2:ℂ)^(2*k-1) * (Complex.pi)^(2*k) *
        (algebraMap ℚ ℂ (bernoulli (2*k))) / (Nat.cast (2*k)!)) := by
  sorry
