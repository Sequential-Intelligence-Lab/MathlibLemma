import Mathlib

lemma gronwallBound_limit_at_infty_nonposK
    {δ K ε : ℝ} (hK : K < 0) :
    Tendsto (fun x => gronwallBound δ K ε x) atTop (𝓝 (ε / K)) := by
  sorry
