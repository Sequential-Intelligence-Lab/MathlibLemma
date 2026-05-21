import Mathlib

lemma gronwallBound_le_exp_of_nonneg (δ K ε x : ℝ)
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε) (hKx : 0 ≤ K * x) :
    gronwallBound δ K ε x ≤ (δ + ε * x) * exp (K * x) := by
  sorry
