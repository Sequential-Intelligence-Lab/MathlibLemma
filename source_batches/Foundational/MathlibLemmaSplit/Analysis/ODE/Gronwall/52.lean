import Mathlib

lemma gronwallBound_limit_K_to_zero {δ ε x : ℝ} :
    Tendsto (fun K => gronwallBound δ K ε x) (𝓝 0) (𝓝 (δ + ε * x)) := by
  sorry
