import Mathlib

lemma gronwallBound_limit_at_infty_zeroK
    {δ ε : ℝ} :
    Tendsto (fun x => gronwallBound δ 0 ε x / x) atTop (𝓝 ε) := by
  sorry
