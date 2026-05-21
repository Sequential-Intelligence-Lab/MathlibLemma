import Mathlib

lemma gronwallBound_hasDerivAt_real
    {δ K ε : ℝ} :
    HasDerivAt (fun x : ℝ => gronwallBound δ K ε x)
      (fun x => K * gronwallBound δ K ε x + ε) := by
  sorry
