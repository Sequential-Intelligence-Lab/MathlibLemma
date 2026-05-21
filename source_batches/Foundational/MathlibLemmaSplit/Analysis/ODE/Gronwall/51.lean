import Mathlib

lemma gronwallBound_limit_ε_to_zero {δ K x : ℝ} (hK : K ≠ 0) :
    Tendsto (fun ε => gronwallBound δ K ε x) (𝓝 0) (𝓝 (δ * exp (K * x))) := by
  sorry
