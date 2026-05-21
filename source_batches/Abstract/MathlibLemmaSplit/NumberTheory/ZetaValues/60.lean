import Mathlib

lemma hasSum_zeta_nat_strictMono (k : ℕ) (hk : k ≠ 0) :
    ∀ ⦃x y : ℝ⦄, x < y →
      (∑' n : ℕ, 1 / (n : ℝ)^(2*k) * Real.cos (2*Real.pi*n*x)) <
      (∑' n : ℕ, 1 / (n : ℝ)^(2*k) * Real.cos (2*Real.pi*n*y)) := by
  sorry
