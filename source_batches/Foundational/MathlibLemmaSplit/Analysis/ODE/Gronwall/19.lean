import Mathlib

lemma gronwallBound_deriv (δ K ε : ℝ) :
    HasDerivAt (fun x => gronwallBound δ K ε x) (fun x => K * gronwallBound δ K ε x + ε) :=
by
  sorry
