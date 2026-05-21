import Mathlib

lemma gronwallBound_eq_exp_formula_iff {δ K ε : ℝ} :
    (∀ x, gronwallBound δ K ε x =
      δ * exp (K * x) + ε / K * (exp (K * x) - 1)) ↔ K ≠ 0 := by
  sorry
