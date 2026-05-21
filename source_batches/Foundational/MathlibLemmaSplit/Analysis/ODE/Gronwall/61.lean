import Mathlib

lemma gronwallBound_add_x_nonneg
    {δ K ε x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε) (hK : 0 ≤ K) :
    gronwallBound δ K ε (x + y) ≤
      gronwallBound δ K ε x * exp (K * y) + (ε / K) * (exp (K * (x + y)) - exp (K * x)) := by
  sorry
