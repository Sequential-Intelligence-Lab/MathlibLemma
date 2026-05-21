import Mathlib

lemma gronwallBound_sub (δ K ε x y : ℝ) :
    gronwallBound δ K ε (x - y) =
      if K = 0 then δ + ε * (x - y)
      else δ * Real.exp (K * (x - y)) +
        ε / K * (Real.exp (K * (x - y)) - 1) := by
  -- This is just the definition of `gronwallBound` specialized to `t = x - y`.
  simpa [gronwallBound]