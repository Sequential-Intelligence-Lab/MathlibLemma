import Mathlib

lemma gronwallBound_solve_linearODE
    {δ K ε : ℝ} :
    ∀ x, gronwallBound δ K ε x =
      δ * exp (K * x) + ∫ t in (0)..x, ε * exp (K * (x - t)) := by
  sorry
