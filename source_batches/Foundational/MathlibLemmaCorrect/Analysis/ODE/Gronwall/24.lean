import Mathlib

lemma gronwallBound_add_x (δ K ε x y : ℝ) :
    gronwallBound δ K ε (x + y) =
      if K = 0 then δ + ε * (x + y)
      else δ * exp (K * (x + y)) + ε / K * (exp (K * (x + y)) - 1) := by
  unfold gronwallBound; split_ifs <;> simp [*]
