import Mathlib

lemma gronwallBound_zero_δ_iff {K ε x : ℝ} :
    gronwallBound 0 K ε x = 0 ↔ ε = 0 ∨ x = 0 ∨ K ≠ 0 ∧ exp (K * x) = 1 := by
  sorry
